From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Add patch for db_key_base length bug, fix descriptions
Date: Tue, 16 Feb 2021 07:18:53 +0000
Message-ID: <113201.rc576595328@nixpkgs.nixlore.dev>
In-Reply-To: <113201.patch.7a67a2d1a890@nixpkgs.nixlore.dev>
References: <113201@nixpkgs.nixlore.dev> <113201.patch.7a67a2d1a890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113201#discussion_r576595328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -118,7 +118,14 @@ stdenv.mkDerivation {
> [...]
> -  patches = [ ./remove-hardcoded-locations.patch ];
> +  patches = [
> +    ./remove-hardcoded-locations.patch
> +
> +    # Use the exactly 32 byte long version of db_key_base with
> +    # aes-256-gcm, see
> +    # https://gitlab.com/gitlab-org/gitlab/-/merge_requests/53602
> +    ./secrets_db_key_base_length.patch

Can we use fetchpatch with https://gitlab.com/gitlab-org/gitlab/-/commit/dea620633d446ca0f53a75674454ff0dd4bd8f99.patch ?
