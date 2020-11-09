From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Mon, 09 Nov 2020 14:15:22 +0000
Message-ID: <102632.c724039582@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-724039582
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 Do you mean a check for the Nix version? If so, the file in question already seems to have those in a few places. ([here](https://github.com/kisik21/nixpkgs/blob/nix-fix-sandbox-paths/nixos/modules/services/misc/nix-daemon.nix#L11))

Maybe something like this could work? (simplified)

```nix
let
  sandboxSetting = if versionAtLeast nixVersion "???" then
    "sandbox-paths"
  else
    "extra-sandbox-paths";
in pkgs.writeFile "nix.conf" ''
  ...
  ${sandboxSetting} = ${toString cfg.sandboxPaths}
  ...
''
```

EDIT: It seems like having `sandbox-paths` in your `nix.conf` also overrides some important default settings, so this won't work reliably. However, `extra-sandbox-paths` no longer working seems to have been caused by a bug which has already been fixed on Nix master. (Confirmed [here](https://github.com/NixOS/nixpkgs/pull/103137#issuecomment-724037282) by Eelco Dolstra himself.)
