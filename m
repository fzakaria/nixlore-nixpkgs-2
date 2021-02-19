From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 19 Feb 2021 05:48:16 +0000
Message-ID: <105026.rc578944584@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.f067102afec8@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.f067102afec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r578944584
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/remove-references-to/default.nix b/pkgs/build-support/remove-references-to/default.nix
> @@ -3,32 +3,33 @@
> [...]
> +  name = "remove-references-to";
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir $out/bin

Missing `-p` here?

```
mkdir: cannot create directory '/nix/store/pdrs9x9q6q59v3q5bhbnfx4cm833lh7b-remove-references-to/bin': No such file or directory
```
