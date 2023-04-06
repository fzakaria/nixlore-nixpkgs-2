From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Thu, 06 Apr 2023 20:32:40 +0000
Message-ID: <225044.rc1160234665@nixpkgs.nixlore.dev>
In-Reply-To: <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1160234665
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -3,7 +3,15 @@
> [...]
> +    args.duneVersion or (
> +        if builtins.hasAttr "useDune2" args then
> +          if args.useDune2 or true then
> +            builtins.trace "`useDune2 = true` is deprecated please consider replacing it with duneVersion = \"2\"" "2"
> +          else
> +            builtins.trace "`useDune2 = false` is deprecated please consider replacing it with duneVersion = \"1\"" "1"
> +        else "2"
> +      ); in

I tested this change with this file:

dune.nix:
```nix
dune = args: args.duneVersion or (if args.useDune2 or true then "2" else "1")
dune = args:
    args.duneVersion or (
        if builtins.hasAttr "useDune2" args then
          if args.useDune2 or true then
            builtins.trace "`useDune2 = true` is deprecated please consider replacing it with duneVersion = \"2\"" "2"
          else
            builtins.trace "`useDune2 = false` is deprecated please consider replacing it with duneVersion = \"1\"" "1"
        else "2"
      )

assert (dune { }) == "2"; true
assert (dune { useDune2 = true; }) == "2"; true 
assert (dune { useDune2 = false; }) == "1"; true

assert (dune { duneVersion = "1"; }) == "1"; true
assert (dune { duneVersion = "1"; useDune2 = true; }) == "1"; true
assert (dune { duneVersion = "1"; useDune2 = false; }) == "1"; true

assert (dune { duneVersion = "2"; }) == "2"; true
assert (dune { duneVersion = "2"; useDune2 = true; }) == "2"; true
assert (dune { duneVersion = "2"; useDune2 = false; }) == "2"; true

assert (dune { duneVersion = "3"; }) == "3"; true
assert (dune { duneVersion = "3"; useDune2 = true; }) == "3"; true
assert (dune { duneVersion = "3"; useDune2 = false; }) == "3"; true
```
and this command `nix repl < dune.nix 2>&1 | grep -v TCSADRAIN` I see no assert triggered ans see only two trace.

If you uncomment the second implementation you get the same result. I enumerated all possible case (duneVersion: absent, "1", "2" and "3", useDune2: absent, true, false). So I am confident this change will doesn't cause regression.
