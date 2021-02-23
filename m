From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Add patch for db_key_base length bug, fix descriptions
Date: Tue, 23 Feb 2021 08:36:36 +0000
Message-ID: <113201.rc580849852@nixpkgs.nixlore.dev>
In-Reply-To: <113201.rc576595328@nixpkgs.nixlore.dev>
References: <113201@nixpkgs.nixlore.dev> <113201.rc576595328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113201#discussion_r580849852
X-GitHub-Login: talyz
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

We could, but my concern is that it could break if I have to rebase or otherwise rewrite the history upstream.
