From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Fri, 07 Jan 2022 01:41:22 +0000
Message-ID: <153658.rc779975768@nixpkgs.nixlore.dev>
In-Reply-To: <153658.rc779902778@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev> <153658.rc779902778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#discussion_r779975768
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcamera/default.nix b/pkgs/development/libraries/libcamera/default.nix
> @@ -44,13 +54,19 @@ stdenv.mkDerivation {
> [...]
>  
>      # lttng tracing
>      lttng-ust
>  
>      gtest
>    ];
>  
> +  FONTCONFIG_FILE = fontsConf;

Seems indeed to be to the documentation. Build log says
```
[256/378] Generating doxygen with a custom commandap_ipa_proxyxyrialization_test.cpp.oK[Kerializer_test.cpp.o.o
/build/libcamera-1db1e31/src/libcamera/base/file.cpp:49: warning: no matching class member found for
  libcamera::File::MapFlag::NoOption
<a few more similar warnings but this looks like it's interspersed here from another command running in parallel>
sh: latex: not found
error: Problems running latex. Check your installation or look for typos in _formulas.tex and check _formulas.log!
sh: dvips: not found
error: Problems running dvips. Check your installation!
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
...
```
The documentation is built with sphinx, which does mention LaTeX as one backend (for pdf rendering) right on its landing page. There is no option for the documentation format and the `meson.build` for the documentation specifically requests html output so my best guess is that this is sphinx probing the environment to determine which backends are actually usable.
