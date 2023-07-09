From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add plugin support
Date: Sun, 09 Jul 2023 08:38:20 +0000
Message-ID: <240521.c1627648790@nixpkgs.nixlore.dev>
In-Reply-To: <240521@nixpkgs.nixlore.dev>
References: <240521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240521#issuecomment-1627648790
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How very strange... Today I updated my flakes again in https://github.com/pbek/nixcfg and when I wanted to switch to the new configuration I got the error message:

```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixos-system-pluto-23.11.20230706.3c74875'
         whose name attribute is located at /nix/store/b6028bvfc4fvg8qvlqvvj4ldqwalc9cs-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'activationScript' of derivation 'nixos-system-pluto-23.11.20230706.3c74875'

         at /nix/store/b6028bvfc4fvg8qvlqvvj4ldqwalc9cs-source/nixos/modules/system/activation/top-level.nix:112:5:

          111|     installBootLoader = config.system.build.installBootLoader;
          112|     activationScript = config.system.activationScripts.script;
             |     ^
          113|     dryActivationScript = config.system.dryActivationScript;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Jetbrains IDEs with build 231.9161.47 are not in nixpkgs. Try update_plugins.py with --with-build?
```

I'm still using the same config to include the JetBrains tools:

https://github.com/pbek/nixcfg/blob/ef094d5e85bb2cfbd1d5bac3416b6b4d9120e442/modules/mixins/jetbrains.nix#L5-L9

Does anyone have a clue about getting around this?
