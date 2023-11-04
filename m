From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sat, 04 Nov 2023 02:14:53 +0000
Message-ID: <238331.rc1382318177@nixpkgs.nixlore.dev>
In-Reply-To: <238331.rc1381402712@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.rc1381402712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1382318177
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -49,12 +101,16 @@ rec {
> [...]
> -        && final.parsed.kernel == platform.parsed.kernel;
> -      isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
> +
> +      # 2023-06-17: `platform.canExecute` is deprecated in favor of `lib.systems.canExecute platform`
> +      canExecute        = canExecutePlaceholder final;
> +
> +      # 2023-06-17: `platform.emulatorAvailable` has been removed in favor of `lib.systems.emulatorAvailable platform`
> +      emulatorAvailable = emulatorAvailablePlaceholder final;

See https://github.com/NixOS/nixpkgs/commit/5d8e668d16f7ce7c32399007d3a49a27322ac3ed#diff-2165823a8d82c5dd1353601bd290df8bd431f9ee2096750d9ef655cf5d251998R37-R47

```nix
 # These definitions have to be floated out into a `let … in` binding to ensure
 # that they are the same exact value struct in the evaluating Nix
 # implementation. Due to a quirk in how equality is implemented, values including
 # functions are considered equal if they have the same memory location as long as
 # they are inside a container value and not compared directly. Thus any attribute
 # set will compare equal to itself even if it contains functions.
 # By floating the functions out of the attribute set construction we'll ensure
 # that the functions have the same memory location regardless of what call to
 # lib.systems.elaborate produced them. This ensures that platform sets will be
 # equal even if they have been constructed by different calls to lib.systems.elaborate
 # —as long as their other contents are the same.
```
