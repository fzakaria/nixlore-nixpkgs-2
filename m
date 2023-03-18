From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 17:04:31 +0000
Message-ID: <221862.rc1141059402@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141059402
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +      # We need to extract the app.asar file
> +      asar extract $opt/resources/app.asar ./app
> +
> +      # Remove lines 114 to 116 (inclusive) and replace with ''${localePaths}
> +      sed -i '114,116d' ./app/node_modules/spell-check/lib/locale-checker.js
> +      echo 'sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js'
> +      sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js

This seems abit fragile, any line change could break the patching and only cause an error when this file gets run after the build.

Haven't taken a look at the exact code this replaces and not too fluent in JS, but maybe you could instead write a patch with smth like
```js
const NIX_LOCALE_PATHS = [ @localePaths@ ];
for (let nixLocalePathsIndex = 0; nixLocalePathsIndex < NIX_LOCALE_PATHS.length; ++nixLocalePathsIndex) {
  searchPaths.push(NIX_LOCALE_PATHS[nixLocalePathsIndex]);
}
```
and use [`substituteAll`](https://nixos.org/manual/nixpkgs/stable/#fun-substituteAll) on it to fill in the placeholder?
```nix
localePaths = lib.strings.concatMapStringsSep ", " (path: "'${path}'") localeDerivations;
```
