From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:03:47 +0000
Message-ID: <221862.rc1141042213@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141042213
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      # Remove lines 114 to 116 (inclusive) and replace with ''${localePaths}
> +      sed -i '114,116d' ./app/node_modules/spell-check/lib/locale-checker.js
> +      echo 'sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js'
> +      sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js
> +      # Rebuild app.asar and clean up
> +      asar pack ./app $opt/resources/app.asar
> +      rm -rf ./app
> +    fi

`lib.optionalString` seems more appropriate than bash variables here.
```suggestion
  '' + lib.optionalString useHunspell ''
    # Patch the hunspell dictionaries
    # We need to patch the already existing app.asar.unpacked, and add python3
    # to resources/app.asar.unpacked/node_modules/tree-sitter-bash/build/node_gyp_bins/python3
    rm $opt/resources/app.asar.unpacked/node_modules/tree-sitter-bash/build/node_gyp_bins/python3
    ln -s ${python3}/bin/python3 $opt/resources/app.asar.unpacked/node_modules/tree-sitter-bash/build/node_gyp_bins/python3

    # We need to extract the app.asar file
    asar extract $opt/resources/app.asar ./app

    # Remove lines 114 to 116 (inclusive) and replace with ''${localePaths}
    sed -i '114,116d' ./app/node_modules/spell-check/lib/locale-checker.js
    echo 'sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js'
    sed -i "114i ${localePatchs}" ./app/node_modules/spell-check/lib/locale-checker.js
    # Rebuild app.asar and clean up
    asar pack ./app $opt/resources/app.asar
    rm -rf ./app
  '' + ''
```
