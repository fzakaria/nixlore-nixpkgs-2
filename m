From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Thu, 21 Jul 2022 05:45:32 +0000
Message-ID: <171577.rc926273748@nixpkgs.nixlore.dev>
In-Reply-To: <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.patch.cd562ab86264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r926273748
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  pythonImportsCheck = [
> +    "playwright"
> +  ];
> +
> +  postInstall = ''
> +    # use nix's nodejs instead of playwright's nodejs
> +    substituteInPlace "$out/lib/${python.libPrefix}/site-packages/playwright/driver/playwright.sh" \
> +      --replace '"$SCRIPT_PATH/node"' '"${nodejs}/bin/node"'

This should actually make `playwright.sh` runnable:

```suggestion
    pushd $out/lib/${python.libPrefix}/site-packages/playwright/driver

    # use nix's nodejs instead of playwright's nodejs
    substituteInPlace playwright.sh --replace '"$SCRIPT_PATH/node"' '"${nodejs}/bin/node"'
    rm node

    # Hard-code the script path to be our $out directory. The alternative would be to add coreutils
    # to the closure and use realpath like the upstream script does.
    substituteInPlace playwright.sh --replace \
      'SCRIPT_PATH="$(cd "$(dirname "$0")" ; pwd -P)"' \
      "SCRIPT_PATH=$(pwd)"

    patchShebangs playwright.sh
    popd
```

The interesting (new) stuff here is patching the shebang (upstream uses `/bin/sh`) and replacing the SCRIPT_PATH with a static pointer to `$out`. The alternative would have been to add coreutils to the closure, and leave the script as-is, but this should work as well.

Funny thing is, by now we have patched every single line from the upstream script. It might even be easier to do something like this instead:

```bash
pushd "$out/lib/${python.libPrefix}/site-packages/playwright/driver"
rm playwright.sh node
makeWrapper ${nodejs}/bin/node playwright.sh \
  --add-flags "$(pwd)/package/lib/cli/cli.js"
popd
```

Not sure which of the two approaches would be better maintainable in the long term. I have no idea where `playwright.sh` comes from and how often it's changed.
