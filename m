From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Sun, 23 Jul 2023 01:31:34 +0000
Message-ID: <242397.rc1271367430@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.ae753b969c04@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.ae753b969c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1271367430
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md
> @@ -0,0 +1,51 @@
> [...]
> +/* . . . */
> +
> +   nativeBuildInputs = [
> +     zigHook
> +   ];
> +
> +/* . . . */
> +}

maybe something like this could be better

```suggestion
{ lib
, stdenv
, zigHook
}:

stdenv.mkDerivation {
  # ...

  nativeBuildInputs = [
    zigHook
  ];
  
  zigBuildFlags = [ "-Dman-pages" ];

  dontUseZigCheck = true;

  # ...
}
```
