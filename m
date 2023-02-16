From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Thu, 16 Feb 2023 00:59:25 +0000
Message-ID: <212712.rc1107899127@nixpkgs.nixlore.dev>
In-Reply-To: <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1107899127
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,139 @@
> [...]
> -    name = "bitwarden";
> -    exec = "bitwarden %U";
> -    icon = "bitwarden";
> -    comment = "A secure and free password manager for all of your devices";
> -    desktopName = "Bitwarden";
> -    categories = [ "Utility" ];
> +  patches = [
> +    ./remove-flaky-tests.patch

You can skip specific tests with "--skip=some::test::name", without using a patch.
