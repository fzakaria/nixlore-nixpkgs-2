From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: init at 2.2.53.1
Date: Wed, 09 Sep 2020 16:24:46 +0000
Message-ID: <96882.rc485748078@nixpkgs.nixlore.dev>
In-Reply-To: <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
References: <96882@nixpkgs.nixlore.dev> <96882.patch.041bf6e6ba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96882#discussion_r485748078
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -0,0 +1,50 @@
> [...]
> +  description = "PrusaSlicer fork with more features and faster development cycle";
> +  override = super: {
> +    inherit version pname;
> +
> +    src = fetchFromGitHub {
> +      owner = "supermerill";
> +      repo = "SuperSlicer";
> +      sha256 = "sha256-CAhwmQ63N/XJYToTnIV84lNnjDGNbkmYPzNKNL/wVxs=";

Just out of interest, what do you use to generate the hashes? I get them in the form of e.g.

```
06spy2zk8jik7yc4jvld6666flz2gj2rq4rsc74zadxp1scp0208
```

not encoded as base56 like above. For example when I alter the hash so the build fails (my go to method when I just quickly want to update a derivation) I get

```
hash mismatch in fixed-output derivation '/nix/store/nrgz6mb2zjk4lhk9qmqj32816qgragpf-source':
  wanted: sha256:06spy2zk8jik7yc4jvld6666flz2gj2rq4rsc74zadxp1scp0201
  got:    sha256:06spy2zk8jik7yc4jvld6666flz2gj2rq4rsc74zadxp1scp0208
```

for this commit.
