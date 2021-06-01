From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delve: disable source fortify at runtime
Date: Tue, 01 Jun 2021 05:10:40 +0000
Message-ID: <125160.rc642785391@nixpkgs.nixlore.dev>
In-Reply-To: <125160.patch.c9927ba895f1@nixpkgs.nixlore.dev>
References: <125160@nixpkgs.nixlore.dev> <125160.patch.c9927ba895f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125160#discussion_r642785391
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -14,6 +14,16 @@ buildGoPackage rec {
> [...]
> +  subPackages = [ "cmd/dlv" ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    # fortify source breaks build since delve compiles with -O0
> +    wrapProgram $out/bin/dlv \
> +      --set "disableHardening" fortify

```suggestion
      --prefix disableHardening " " fortify
```
