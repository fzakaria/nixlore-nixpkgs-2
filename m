From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 10 Oct 2023 12:11:38 +0000
Message-ID: <257100.rc1352341439@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1352070580@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1352070580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1352341439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,31 @@
> [...]
> +      };
>  
>        forAllSystems = lib.genAttrs lib.systems.flakeExposed;
>      in
>      {
> +      overlays.default = final: prev: {
> +        lib = prev.lib.extend libVersionInfoOverlay;
> +      };

> I don't know about default - maybe setLibVersion?

Yeah, that's a bad name, yours seems better.

> Shouldn't this always be pre-applied? Users shouldn't have to care about this.

It is pre-applied when using `inputs.nixpkgs.legacyPackages`.

If you use `import inputs.nixpkgs` I'd expect that `default.nix` is evaluated in pure mode for me, i.e. no additional flake involvement.

> so we should provide an alternative, such as nixpkgsFlake.pkgs { }.

I'm not sure I follow here, what exactly do you mean?

Given the expectation I described above, I think it's OK though to not apply overlays magically here. And isn't it under discussion whether `import inputs.foo` (i.e. as a path) should be deprecated anyways?
