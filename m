From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 15:16:11 +0000
Message-ID: <164646.rc833390687@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833390687
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -140,148 +166,150 @@ buildStdenv.mkDerivation ({
> [...]
> +    "buildPhase"
> +    "profilingPhase"
> +    "configurePhase"
> +    "buildPhase"
> +    "fixupPhase"
> +    "installPhase"
> +    "installCheckPhase"
> +  ];

It's generally not a good idea to directly set `phases`. This may cause issue when the default phases change.

```suggestion
  # Add another configure-build-profiling run before the main configure phase.
  preConfigurePhases = lib.optionals pgoSupport [
    "configurePhase"
    "buildPhase"
    "profilingPhase"
  ];
```
