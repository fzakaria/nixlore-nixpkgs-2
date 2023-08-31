From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Thu, 31 Aug 2023 18:38:43 +0000
Message-ID: <246244.c1701571496@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1701571496
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ultimate thing that controls the behaviour of the cc-wrapper is the `NIX_HARDENING_ENABLE` environment variable. ~However I'd be careful playing with it too much because its default value has already had all the platform/toolchain-specific disablements/tweaks applied to it.~ (edit: not quite true)

Suggest grepping nixpkgs for examples of its (rare) use. `libffi` for instance selectively disables fortify by doing:

```
NIX_HARDENING_ENABLE=${NIX_HARDENING_ENABLE/fortify3/}
NIX_HARDENING_ENABLE=${NIX_HARDENING_ENABLE/fortify/}
```

(note the order of the two is important there, and consider why)

_However_, that being said, doing a `hardeningDisable = [ "fortify" ]` doesn't _necessarily_ totally disable fortify. It stops the nix cc-wrapper from applying extra flags, but (currently) the cc-wrapper _doesn't_ explicitly disable any fortify flags the package adds itself. And if the package is already micro-managing which files need fortify and which don't, it's probably doing a good job of successfully enabling it for all the other files.
