From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openxray: 1144-december-2021-rc1 -> 2188-november-2023-rc1
Date: Sat, 04 Nov 2023 13:09:52 +0000
Message-ID: <244426.rc1382390338@nixpkgs.nixlore.dev>
In-Reply-To: <244426.patch.362aba4b17a3@nixpkgs.nixlore.dev>
References: <244426@nixpkgs.nixlore.dev> <244426.patch.362aba4b17a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244426#discussion_r1382390338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -49,20 +52,30 @@ stdenv.mkDerivation rec {
>    cmakeBuildType = "RelWithDebInfo";
>    dontStrip = true;
>  
> +  makeWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
> +    # Needed because of dlopen module loading code

Can't we patch the code instead?
