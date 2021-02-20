From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 20 Feb 2021 18:15:46 +0000
Message-ID: <112951.rc579689596@nixpkgs.nixlore.dev>
In-Reply-To: <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r579689596
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,40 +1,83 @@
> [...]
> 
> +  # Many of these 'samples' (which are really the tests) require using SCIP, and or-tools 8.1
> +  # will just crash if SCIP is not found because it doesn't fall back to using one of
> +  # the available solvers: https://github.com/google/or-tools/blob/b77bd3ac69b7f3bb02f55b7bab6cbb4bab3917f2/ortools/linear_solver/linear_solver.cc#L427
> +  # We don't compile with SCIP because it does not have an open source license.
> +  preBuild = ''
> +    for file in ortools/linear_solver/samples/*.cc; do
> +      if $(grep -q SCIP_MIXED_INTEGER_PROGRAMMING $file); then

```suggestion
      if grep -q SCIP_MIXED_INTEGER_PROGRAMMING $file; then
```
