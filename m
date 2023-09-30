From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOs: environment variables can't be reordered
Date: Sat, 30 Sep 2023 00:59:08 +0000
Message-ID: <258127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258127
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As far as I can tell, there is no way to specify the order in which the environment variables should be set using `environment.variables`, because it's a plain attribute set. The same is true for `environment.sessionVariables`, `environment.profileRelativeEnvVars` and `environment.profileRelativeSessionVariables`. This can lead to some problems.

For example, some programs need the `LOCALE_ARCHIVE` environment variable to be set before attempting to set `LC_ALL`. So if you set
```nix
i18n = {
  defaultLocale = "en_GB.UTF-8";
  extraLocaleSettings.LC_ALL = config.i18n.defaultLocale;
};
```
and try to run
```sh
env -i bash -l -c 'true'
```
you will get an error along the lines of
```
/nix/store/...-set-environment: line 31: warning: setlocale: LC_ALL: cannot change locale (en_GB.UTF-8)
```

This is because the environment variables get sorted alphabetically and `LC_ALL` ends up being set before `LOCALE_ARCHIVE`:
```sh
export LC_ALL="en_GB.UTF-8"
export LOCALE_ARCHIVE="/run/current-system/sw/lib/locale/locale-archive"
```

---

Another example of the problems this behaviour introduces is that variable interpolation will only work sometimes. For example, this works:
```sh
environment.sessionVariables = {
  XDG_CONFIG_HOME       = "\$HOME/.custom_config_path";
  ZDOTDIR               = "\$XDG_CONFIG_HOME/zsh";
};
```
But this doesn't:
```sh
environment.sessionVariables = {
  XDG_CONFIG_HOME       = "\$HOME/.custom_config_path";
  WGETRC                = "\$XDG_CONFIG_HOME/wget";
};
```

Because `"WGETRC"` sorts before `"XDG_CONFIG_HOME"` alphabetically.

Unless you know how environment variables are implemented, this behaviour will probably be quite surprising to most users, and it can be hard to debug such issues (speaking from experience).

### Suggested solution

I think that the "easiest" way to fix this would be to allow `environment.variables`, `sessionVariables`, `profileRelativeEnvVars` and `profileRelativeSessionVariables` to accept an attribute set with extra configuration. This also allows us to future-proof this design somewhat (if we ever want to add more customization options in the future).

So, for example, the following configuration
```nix
environment.sessionVariables = {
  BBB_SOMETHING = {
    value = "bar";
    order = 10;
  };
  AAA_SOMETHING = {
    value = "sorted alphabetically within each order group";
    order = 10;
  };

  AAA_OLD_STYLE_ENVVAR = "same as specifying order 0";
  BBB_NO_ORDER_SPECIFIED = {
    value = "same as specifying order 0";
  };

  ZZZ_MY_ENV_VAR = {
    value = "hello";
    order = -42;
  };
};
```
will produce
```sh
# order -42
export ZZZ_MY_ENV_VAR="hello"
# order 0 (default)
export AAA_OLD_STYLE_ENVVAR="same as specifying order 0"
export BBB_NO_ORDER_SPECIFIED="same as specifying order 0"
# order 10
export AAA_SOMETHING="sorted alphabetically within each order group"
export BBB_SOMETHING="bar"
```

If the order index is not specified, it will be assumed to be 0, negative indices will get sorted before the "default" `environment.variables` (and friends) and positive indices will get sorted after.

It might also be useful to export all environment variables set by NixOs itself with a lower default index (say, -100) so that all "user set" environment variables (by default) are set after the NixOs-specific setup is done.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258127
