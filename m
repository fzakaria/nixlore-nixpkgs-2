From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwimap: fix build on darwin
Date: Sun, 02 Oct 2022 20:11:58 +0000
Message-ID: <194109.rc985290227@nixpkgs.nixlore.dev>
In-Reply-To: <194109.patch.28fd333c1dcb@nixpkgs.nixlore.dev>
References: <194109@nixpkgs.nixlore.dev> <194109.patch.28fd333c1dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194109#discussion_r985290227
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/uwimap/default.nix b/pkgs/tools/networking/uwimap/default.nix
> @@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.washington.edu/imap/";
>      description = "UW IMAP toolkit - IMAP-supporting software developed by the UW";
>      license = lib.licenses.asl20;
> -    platforms = with lib.platforms; linux;
> +    platforms = with lib.platforms; linux ++ darwin;

Can we use `platforms.unix` instead?
