From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Sat, 22 Oct 2022 14:40:54 +0000
Message-ID: <195371.rc1002498380@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc1002210510@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc1002210510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r1002498380
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet/default.nix b/pkgs/applications/display-managers/greetd/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation (finalAtrrs: {
> +  pname = "qtgreet";
> +  version = "unstable-2022-01-24"; # Couldn't get 1.0.0 to build
> +
> +  src = fetchFromGitLab {
> +    owner = "marcusbritanicus";
> +    repo = finalAtrrs.pname;

With:

```
hyperfine --warmup 1 -r 30 'nix-instantiate -A greetd.qtgreet'
Benchmark 1: nix-instantiate -A greetd.qtgreet
  Time (mean ± σ):     558.7 ms ±  12.3 ms    [User: 380.6 ms, System: 92.1 ms]
  Range (min … max):   531.6 ms … 575.0 ms    30 runs
```

Without:

```
hyperfine --warmup 1 -r 30 'nix-instantiate -A greetd.qtgreet'
Benchmark 1: nix-instantiate -A greetd.qtgreet
  Time (mean ± σ):     535.4 ms ±  20.0 ms    [User: 362.9 ms, System: 88.0 ms]
  Range (min … max):   509.1 ms … 578.5 ms    30 runs
```
