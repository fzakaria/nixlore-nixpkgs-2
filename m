From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Fri, 19 May 2023 17:33:18 +0000
Message-ID: <231483.rc1199210934@nixpkgs.nixlore.dev>
In-Reply-To: <231483.patch.becdfbe17c5a@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.patch.becdfbe17c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1199210934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -32,35 +37,80 @@
> [...]
> +          echo 1>&2 -e '\nThe dependency list file was either not given or differs from the expected result.' \
> +                      '\nPlease choose one of the following solutions:' \
> +                      '\n - Duplicate the following file and pass it to the depsListFile argument.' \
> +                      '\n   ${finalAttrs.passthru.dartDeps.depsListFile}' \
> +                      '\n - Set autoDepsList to true (not supported by Hydra or permitted in Nixpkgs)'.
> +          exit 1
> +        fi
> +      ''}

```suggestion
    preUnpack = lib.optionalString (!autoDepsList) ''
      if ! { [ '${lib.boolToString (depsListFile != null)}' = 'true' ] ${lib.optionalString (depsListFile != null) "&& cmp -s <(jq -Sc . '${depsListFile}') <(jq -Sc . '${finalAttrs.passthru.dartDeps.depsListFile}')"}; }; then
        echo 1>&2 -e '\nThe dependency list file was either not given or differs from the expected result.' \
                    '\nPlease choose one of the following solutions:' \
                    '\n - Duplicate the following file and pass it to the depsListFile argument.' \
                    '\n   ${finalAttrs.passthru.dartDeps.depsListFile}' \
                    '\n - Set autoDepsList to true (not supported by Hydra or permitted in Nixpkgs)'.
        exit 1
      fi
    '' +
```
