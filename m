From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unison-ucm: M2g -> M2j
Date: Sun, 24 Oct 2021 15:00:59 +0000
Message-ID: <142751.rc735131244@nixpkgs.nixlore.dev>
In-Reply-To: <142751.patch.b63554651444@nixpkgs.nixlore.dev>
References: <142751@nixpkgs.nixlore.dev> <142751.patch.b63554651444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142751#discussion_r735131244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin
>      mv ucm $out/bin
> -    wrapProgram $out/bin/ucm --prefix PATH ":" "${lib.makeBinPath [ less ]}";
> +    mv ui $out/ui
> +    wrapProgram $out/bin/ucm --prefix PATH ":" "${lib.makeBinPath [ less ]}" --set UCM_WEB_UI "$out/ui";

```suggestion
    wrapProgram $out/bin/ucm \
    	 --prefix PATH ":" "${lib.makeBinPath [ less ]}" \
    	 --set UCM_WEB_UI "$out/ui"
```
