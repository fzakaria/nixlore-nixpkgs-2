From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 05 Dec 2022 19:24:41 +0000
Message-ID: <201562.rc1039992935@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1029435112@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1029435112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1039992935
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/flags.nix b/nixos/modules/services/monitoring/osquery/flags.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +with builtins;
> +with lib;
> +rec {
> +  # conf is the osquery configuration file used when the --config_plugin=filesystem.
> +  # filesystem is the osquery default value for the config_plugin flag.
> +  conf =
> +    if usingFilesystemConfigPlugin then

My priorities here:

1. `cfg.settings` *and* `cfg.flags` "just work" for most users.
2. If you do something "weird" that would result in us writing a config file but it getting ignored, you get a warning.
3. It should be clear from a quick skim of this file what's going on.

I think we're good on (1).

For (2), here's my understanding about the desired behaviors:

 | `--config_plugin`                 | `--config_path`                   | `cfg.settings` | User expectation                                       | What does the module do?                                                     |
| --- | --- | --- | --- | --- |
 | Empty (or `filesystem`)           | Empty                             | Empty          | N/A                                                    | Nothing                                                                      |
 | Empty (or `filesystem`)           | Empty                             | Nonempty       | `cfg.settings` works                                   | Writes `osquery.conf` to default path, and sets `--config_plugin=filesystem` |
 | Empty (or `filesystem`)           | OS path (`/var/lib/foo`)          | Empty          | They can write to `/tmp/foo` at runtime and it'll work | Nothing                                                                      |
 | Empty (or `filesystem`)           | OS path (`/var/lib/foo`)          | Nonempty       | Not sure.                                              | Warn that `cfg.settings` will be ignored                                     |
 | Empty (or `filesystem`)           | Derivation (`pkgs.writeText ...`) | Empty          | Use config from derivation                             | Nothing                                                                      |
 | Empty (or `filesystem`)           | Derivation (`pkgs.writeText ...`) | Nonempty       | Not sure.                                              | Warn that `cfg.settings` will be ignored                                     |
 | Something other than `filesystem` | Ignored                           | Empty          | Use that method to configure.                          | Nothing                                                                      |
 | Something other than `filesystem` | Ignored                           | Nonempty       | Not sure.                                              | Warn that `cfg.settings` will be ignored                                     |

If we agree on that, then the only question is how to make this code clear. My vote is probably:

- Remove the `if usingFilesystemConfigPlugin` check from `conf =`. We can rely on laziness not to write this if it's not needed.
- Set `flagfile = ... ({ config_path = conf; } // cfg.flags` just like it looks currently.
  - Add a `lib.warnIf` for `cfg.settings != {} && (runtimeValueIgnoringConf "config_plugin" "filesystem) != "filesystem") || cfg.flags ? "config_path")` (there might be a cleaner way to write this)

That's the main way we're using `runtimeValueIgnoringConf`. I almost think inlining `runtimeValueIgnoringConf` is clearer:

```nix
cfg.settings != {} && (
  (cfg.flags."config_plugin" or "filesystem") != "filesystem" ||
  cfg.flags ? "config_path"
)
```
