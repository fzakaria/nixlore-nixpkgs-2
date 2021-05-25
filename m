From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: packages for plugins and themes
Date: Tue, 25 May 2021 16:32:28 +0000
Message-ID: <124383.c848028719@nixpkgs.nixlore.dev>
In-Reply-To: <124383@nixpkgs.nixlore.dev>
References: <124383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124383#issuecomment-848028719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124383` at 1758c907 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wordpressPlugins.webp-converter-for-media <https://gist.github.com/2e97fa358239fc839efa022f0bf53ca4>

  14 packages built successfully:

- wordpressPlugins.anti-spam-bee
- wordpressPlugins.async-javascript
- wordpressPlugins.breeze
- wordpressPlugins.co-authors-plus
- wordpressPlugins.code-syntax-block
- wordpressPlugins.disable-xml-rpc
- wordpressPlugins.jetpack
- wordpressPlugins.lightbox-with-photoswipe
- wordpressPlugins.opengraph
- wordpressPlugins.simple-login-captcha
- wordpressPlugins.wp-gdpr-compliance
- wordpressPlugins.wp-statistics
- wordpressPlugins.wp-user-avatar
- wordpressThemes.geist

  29 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:127:5:
```
    |
127 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/web-apps/wordpress/plugins.nix:25:14:
```
   |
25 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:83:5:
```
   |
83 |     buildInputs = [ pkgs.unzip pkgs.php ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/wordpress/themes.nix:27:7:
```
   |
27 |       installPhase = "mkdir -p $out; cp -R * $out/";
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:25:14:
```
   |
25 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:105:5:
```
    |
105 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: unused-argument

Unused argument: `path`.
Near pkgs/servers/web-apps/wordpress/themes.nix:19:5:
```
   |
19 |     path ? lib.getName themeName,
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/web-apps/wordpress/plugins.nix:25:14:
```
   |
25 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:182:5:
```
    |
182 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:138:5:
```
    |
138 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/web-apps/wordpress/themes.nix:25:14:
```
   |
25 |       inherit themeName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:61:5:
```
   |
61 |     buildInputs = [ pkgs.unzip ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:94:5:
```
   |
94 |     buildInputs = [ pkgs.unzip ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/web-apps/wordpress/themes.nix:25:14:
```
   |
25 |       inherit themeName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:171:5:
```
    |
171 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:149:5:
```
    |
149 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:25:14:
```
   |
25 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `src`.
Near pkgs/servers/web-apps/wordpress/themes.nix:12:5:
```
   |
12 |     src,
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:40:5:
```
   |
40 |     buildInputs = [ pkgs.unzip ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:160:5:
```
    |
160 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: unused-argument

Unused argument: `src`.
Near pkgs/servers/web-apps/wordpress/plugins.nix:12:5:
```
   |
12 |     src,
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:27:7:
```
   |
27 |       installPhase = "mkdir -p $out; cp -R * $out/";
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/servers/web-apps/wordpress/themes.nix:25:14:
```
   |
25 |       inherit themeName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:72:5:
```
   |
72 |     buildInputs = [ pkgs.unzip ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:50:5:
```
   |
50 |     buildInputs = [ pkgs.unzip ];
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/plugins.nix:116:5:
```
    |
116 |     buildInputs = [ pkgs.unzip ];
    |     ^
```
- warning: unused-argument

Unused argument: `path`.
Near pkgs/servers/web-apps/wordpress/plugins.nix:19:5:
```
   |
19 |     path ? lib.getName pluginName,
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/wordpress/themes.nix:40:5:
```
   |
40 |     buildInputs = [ pkgs.unzip ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/web-apps/wordpress/themes.nix:25:14:
```
   |
25 |       inherit themeName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
