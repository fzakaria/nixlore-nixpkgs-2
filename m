From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: update, fix failing build
Date: Sat, 13 May 2023 18:10:30 +0000
Message-ID: <231177.rc1193021136@nixpkgs.nixlore.dev>
In-Reply-To: <231177.rc1191679716@nixpkgs.nixlore.dev>
References: <231177@nixpkgs.nixlore.dev> <231177.rc1191679716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231177#discussion_r1193021136
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glasgow/default.nix b/pkgs/tools/misc/glasgow/default.nix
> @@ -9,28 +9,36 @@
> [...]
> -  nativeBuildInputs = [ python3.pkgs.setuptools-scm sdcc ];
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools-scm
> +    sdcc
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "amaranth"

In fact the comments for `pythonRelaxDepsHook` note:

```
# Currently unsupported: URL specs (foo @ https://example.com/a.zip).
```
