From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use toShellVars for paperless-manage
Date: Mon, 10 Jul 2023 16:40:33 +0000
Message-ID: <242275.c1629332912@nixpkgs.nixlore.dev>
In-Reply-To: <242275@nixpkgs.nixlore.dev>
References: <242275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242275#issuecomment-1629332912
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu, tbh, I'd prefer to avoid `toShellVars`'s pessimized loop over `env`, given Nix' performance issues.
Alternative:
```nix
manage = pkgs.writeShellScript "manage" ''
   ${lib.concatStringsSep "\n" (mapAttrsToList (name: val: "export ${name}=${escapeShellArg val}") env)}
   exec ${pkg}/bin/paperless-ngx "$@"
'';
```
This avoids:
- The `isValidPosixName` regex check. All var names that paperless accepts are POSIX compatible.
- The value type checks. These are always strings. (We should change `extraConfig.type` to `attrsOf str`).

Weak preference, so I'm fine with ACKing this PR as it is.
