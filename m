From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Fri, 24 Mar 2023 11:34:14 +0000
Message-ID: <221862.rc1147460495@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147436592@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147436592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1147460495
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +    # We need to extract the app.asar file
> +    asar extract $opt/resources/app.asar ./app
> +
> +    # Remove lines 114 to 116 (inclusive) and replace with ''${localePaths}
> +    sed -i '114,116d' ./app/node_modules/spell-check/lib/locale-checker.js
> +    echo 'sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js'
> +    sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js

It should be possible if we create the patch at build-time (considering the languages to add is defined by `languages` in the argument attrSet. Is there a clean and official way to generate patchs at runtime ? (since providing `patches` to `mkDerivations`, as far as I can understand, can only take patches provided with this derivation)
