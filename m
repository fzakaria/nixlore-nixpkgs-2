From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktlint: add gnused to the script's path
Date: Wed, 28 Sep 2022 19:10:57 +0000
Message-ID: <193069.rc982772907@nixpkgs.nixlore.dev>
In-Reply-To: <193069.patch.80eaa7f2a37e@nixpkgs.nixlore.dev>
References: <193069@nixpkgs.nixlore.dev> <193069.patch.80eaa7f2a37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193069#discussion_r982772907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ktlint/default.nix b/pkgs/development/tools/ktlint/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> -    wrapProgram $out/bin/ktlint --prefix PATH : "${jre_headless}/bin"
> +    wrapProgram $out/bin/ktlint --prefix PATH : "${jre_headless}/bin:${gnused}/bin"

```suggestion
    wrapProgram $out/bin/ktlint --prefix PATH : "${lib.makeBinPath [ jre_headless gnused ]}"
```
