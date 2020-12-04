From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Fri, 04 Dec 2020 17:04:45 +0000
Message-ID: <91724.rc536245632@nixpkgs.nixlore.dev>
In-Reply-To: <91724.rc535240492@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.rc535240492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r536245632
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -81,6 +92,61 @@ let
> [...]
> +              }
> +            ) {} extensions;
> +        }
> +        // extraPolicies;
> +      };
> +
> +      mozillaCfg = builtins.toFile "mozilla.cfg" ''
> +// First line must be a comment

@Luis-Hebendanz: `toFile` only takes strings, the stripping is caused by `''...''`. I don't however see any tab characters involved here. Checking this quickly via `nix repl` results in:

```
nix-repl> builtins.readFile (builtins.toFile "mozilla.cfg" ''
                  // First line must be a comment
          
                  // Disables addon signature checking
                  // to be able to install addons that do not have an extid
                  // Security is maintained because only user whitelisted addons
                  // with a checksum can be installed
                  lockPref("xpinstall.signatures.required", false);
                  ...
          '')
"// First line must be a comment\n\n// Disables addon signature checking\n// to be able to install addons that do not have an extid\n// Security is maintained because only user whitelisted addons\n// with a checksum can be installed\nlockPref(\"xpinstall.signatures.required\", false);\n...\n"

nix-repl>
```
