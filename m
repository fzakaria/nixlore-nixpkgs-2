From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-alpha.26.0.13 -> 1.0.0-alpha.28.1.3
Date: Sun, 30 Jan 2022 08:45:19 +0000
Message-ID: <157299.r867068261@nixpkgs.nixlore.dev>
In-Reply-To: <157299@nixpkgs.nixlore.dev>
References: <157299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157299#pullrequestreview-867068261
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build from this PR and I'm getting this error:

```
A full log can be found at /build/source/build/meson-logs/meson-log.txt
error: builder for '/nix/store/gxj2mr16wzp09r9kjfwcimm6bvsi6s0g-zrythm-1.0.0-alpha.28.1.3.drv' failed with exit code 1;
       last 10 log lines:
       > Program /nix/store/hh9wkdk2q8grgfgn42iwss1yq4mf73g3-carla-2.4.1/lib/carla/carla-bridge-lv2-x11 found: YES (/nix/store/hh9wkdk2q8grgfgn42iwss1yq4mf73g3-carla-2.4.1/lib/carla/carla-bridge-lv2-x11)
       > Checking for function "carla_get_native_patchbay_cv8_plugin" with dependency carla-host-plugin: NO
       > Checking for function "carla_get_audio_port_hints" with dependency carla-host-plugin: NO
       > Dependency rtmidi found: NO found 4.0.0 but need: '>= 5.0.0'
       > Run-time dependency rtmidi found: NO (tried pkgconfig and cmake)
       > Looking for a fallback subproject for the dependency rtmidi
       >
       > meson.build:1151:0: ERROR: Automatic wrap-based subproject downloading is disabled
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/gxj2mr16wzp09r9kjfwcimm6bvsi6s0g-zrythm-1.0.0-alpha.28.1.3.drv'.
 ```
 
 I guess we should try to bump rtmidi to 5.0.0 in nixpkgs before we can merge this.
