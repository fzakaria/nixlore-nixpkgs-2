From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 23:50:46 +0000
Message-ID: <112477.rc602806695@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602702880@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602702880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602806695
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +    runHook preInstall
> +
> +    mix release --no-deps-check --path "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''

Here is what I also tried.
- using `rg` I couldn't find any related reference
- using 
```
❯ nix path-info -S ./result
/nix/store/023463n9h5alv79zgqz78d195y5bvpxl-union-0.0.1   395793744
```
it looks like the resulting derivation is about the same size as the original one. Maybe I misunderstood something, but I thought the point of this patch was to reduce the size of the derivation. Maybe nix path-info does not give you the size including the references?
Or perhaps, when installing the resulting derivation, with this reference it will require the target machine to have erlang installed?
Let me add that as a TODO then. I'll make further testing once the PR is merged.
