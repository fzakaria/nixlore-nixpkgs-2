From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Sat, 21 Jan 2023 16:10:13 +0000
Message-ID: <161812.rc1083306066@nixpkgs.nixlore.dev>
In-Reply-To: <161812.rc814732519@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev> <161812.rc814732519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#discussion_r1083306066
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -207,6 +210,21 @@ stdenv.mkDerivation {
>    passthru = {
>      inherit boehmgc;
>  
> +    tests = lib.optionalAttrs enableStatic {

> I tried that but it's actually tricky. I didn't find a way to only apply that rule to the "out" output, and not the "dev" one.

that's now possible with __structuredAttrs support in nixpkgs

for how to do it see https://nixos.org/manual/nix/stable/release-notes/rl-2.2.html

```nix
outputChecks."out" = {
  # The closure of 'out' must not be larger than 256 MiB.
  maxClosureSize = 256 * 1024 * 1024;

  # It must not refer to C compiler or to the 'dev' output.
  disallowedRequisites = [ stdenv.cc "dev" ];
};

outputChecks."dev" = {
  # The 'dev' output must not be larger than 128 KiB.
  maxSize = 128 * 1024;
};
```
