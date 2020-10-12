From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 18:04:04 +0000
Message-ID: <100066.rc503453822@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503453822
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -28,7 +32,15 @@
> [...]
> +assert stdenv.lib.assertMsg (!ngspiceSupport)
> +  "nspiceSupport is deprecated. Use withNgspice instead.";
> +assert stdenv.lib.assertMsg (!oceSupport)
> +  "oceSupport is deprecated. Use withOCE instead.";
> +assert stdenv.lib.assertMsg (!scriptingSupport)
> +  "scriptingSupport is deprecated. Use withScripting instead.";
> +assert stdenv.lib.assertMsg (!withOCCT)
> +  "withOCCT is deprecated. Use withOCC instead.";

On a 2nd thought, now it hits me that we didn't have a deprecation period :laughing: . Personally I'm in favor of doing small incompatible changes like this without warning, but at least we should comply to the definition of the words we are using. So maybe (example):

```
Please use `withOCCT` instead of `withOCC`
```

Or:

```
`withOCCT` was renamed to `withOCC` for the sake of consistency with upstream cmake options
```

And:

```
`scriptingSupport` was renamed to `withScripting` for the sake of consistency with other kicad nix arguments.
```
