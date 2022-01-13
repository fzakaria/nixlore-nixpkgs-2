From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Thu, 13 Jan 2022 18:50:21 +0000
Message-ID: <154773.rc784237875@nixpkgs.nixlore.dev>
In-Reply-To: <154773.rc783296621@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.rc783296621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r784237875
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  patches = [
> +    ./patch-shebang.diff
> +  ];
> +
> +  PIJUICE_BUILD_BASE = 1;
> +
> +  sourceRoot = "source/Software/Source";

My personal reason is a subtle under-documented feature.

Usually, `fetchFromGitHub` sets the unpacked source file as `source` - more generally, whatever was set as `name` parameter for `fetchFromGitHub`. E.g. in the example below:

```nix
src = fetchFromGitHub {
   name = "foobar-sourceCode-xyz";
   owner = . . .;
   repo = . . .;
   . . .
};
```

the unpacked directory will be `foobar-sourceCode-xyz`.

This way, `sourceRoot` will be set to `foobar-sourceCode-xyz` in the example above.

Resetting `sourceRoot`, therefore, depends on the `name` attribute. If, by any reason, the fetcher changes this, then codes like `sourceRoot = "source/...";` will break.

--------------------------------

However, this is a "corner case". Do whatever you like.
