From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] toShell*: turn nix data-structures into its shell equivalents
Date: Sat, 27 Nov 2021 07:10:15 +0000
Message-ID: <147551.c980515801@nixpkgs.nixlore.dev>
In-Reply-To: <147551@nixpkgs.nixlore.dev>
References: <147551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147551#issuecomment-980515801
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That `eval` mechanism is unnecessarily complicated. Why not simplify to this?
> 
> ```nix
> toShellMap = attrs:
>   "(${
>     concatStringsSep " " (mapAttrsToList
>       (key: val: "[${escapeShellArg key}]=${escapeShellArg val}") attrs)
>   })";
> ```
> 
> Usage:
> 
> ```nix
> ''
>   declare -A myMap=${toShellMap myMap}
> ''
> ```

---

I find your proposal very interesting,
changes were applied, 
thanks for your review

I also added two flavors of `toShellMap` and `toShellArray` 
(called `toShellMapFile` and `toShellArrayFile`)

Let me explain why this is a good idea

There are two widely used ways of calling `mkDerivation`:
- external builder:

  ```nix
  mkDerivation {
    builder = ./builder.sh;
  }
  ```
- in-place builder:
  
  ```nix
  mkDerivation {
    builder = builtins.toFile "builder" ''
      source $stdenv/setup
      ...
    '';
  }

If we keep only `toShellMap`
some users would be forced to write
boilerplate like this:

```nix
nixpkgs.stdenv.mkDerivation {
  name = "example";
  builder = ./builder.sh;

  # Unnecessary wrapper, can be abstracted with `toShellMapFile`
  myMapSetup = builtins.toFile "setup" ''
    declare -A myMap=${toShellMap testData}
  '';
}
```

```bash
source $stdenv/setup
source $myMapSetup  

for key in "${!myMap[@]}"; do  
  val=''${myMap[$key]}
  echo $key: $val
done
```

Now, with `toShellMapFile`, users could write:

```nix
nixpkgs.stdenv.mkDerivation {
  name = "example";
  builder = ./builder.sh;

  # Minimal code
  myMapSetup = toShellMapFile "myMap" testData;
}
```

```bash
source $stdenv/setup
source $myMapSetup 

for key in "${!myMap[@]}"; do
  val="${myMap[$key]}"
  echo $key: $val
done
```

and 

```nix
nixpkgs.stdenv.mkDerivation {
  name = "example";

  # Minimal code, also
  builder = builtins.toFile "builder" ''
    declare -A myMap=${toShellMap testData}
  '';
}
```

covering common uses of `mkDerivation` with minimal boilerplate :sparkles:
