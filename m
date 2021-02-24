From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Add patch for db_key_base length bug, fix descriptions
Date: Wed, 24 Feb 2021 13:26:40 +0000
Message-ID: <113201.rc581956488@nixpkgs.nixlore.dev>
In-Reply-To: <113201.rc576595328@nixpkgs.nixlore.dev>
References: <113201@nixpkgs.nixlore.dev> <113201.rc576595328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113201#discussion_r581956488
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

I meant that the commit could get garbage collected when nothing references it anymore, but maybe this isn't really a concern. I'll fix this and just update the url if I update the MR. :)
