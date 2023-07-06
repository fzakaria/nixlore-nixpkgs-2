From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 16:29:09 +0000
Message-ID: <241741.rc1254672201@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254443233@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254443233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254672201
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +{ strictDeps ? true
> +, nativeBuildInputs ? [ ]
> +, enableParallelBuilding ? true
> +, meta ? { }
> +, ...
> +}@attrs:
> +
> +stdenv.mkDerivation (attrs // {

This is a good start. I have an idea and some smaller suggestions. Let's start with the idea and I'll make a few more comments where they matter.

So my idea with #119942 was to allow an overlay composition style of assembling packages. So `zig` integration could be an "overlay", which you can add to any derivation. Note the scare quotes because overlays generally refer to functions applied to the `pkgs` fixpoint instead of the `mkDerivation` arguments fixpoint that we're talking about here.

Now that's not really how #119942 is used today. It had to be integrated into existing builder functions, and doing it this way was not possible in a completely compatible way.
Here you don't have a legacy of existing packages, so you could get a little bit more use out of the overlay style.

Specifically the core of the zig integration could be a two-argument overlay-style function that can be added to *any* derivation by means of `.overrideAttrs`. And `mkDerivation` is just a special case of that, where `super` - I mean `prevAttrs` is `{}`.

This architecture does ask a bit more of you as implementor but not a lot, and in return you can make fewer mistakes that would obstruct the composability of the zig integration.

Alright, so this has been rather abstract so far. Concretely what I'm proposing is to create this overlay and put it in its own file. It'd look something like

```nix
{ zig }:
finalAttrs: prevAttrs: {
  nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ zig ];
  #...
  meta = {
    inherit (zig.meta) platforms;
  } // meta;
}
```

Meanwhile some other attributes may not be appropriate for the overlay, as they might apply only to pure zig projects. You could still have a `buildZigPackage` that sets some defaults, like `strictDeps` and `enableParallelBuilding`, then applies the user packages, and then applies the zig overlay-style function.

Now as for the `*Phase` variables - those don't currently don't compose at all because of the `runHook` invocations. You can't just append to them as that would effectively cause the post hook to run in the middle of the phase.

So maybe we should implement #175605, or forget about this idea altogether. I don't have time now, so I'm afraid it'll be the latter. :(
