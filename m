From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Sun, 24 Sep 2023 00:26:38 +0000
Message-ID: <256761.c1732441449@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-1732441449
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>5 packages removed

This is my bad, `nixpkgs-review` missed these for some reason. These packages set environment variables (not via `env`) that are overridden via `env`, so `mkDerivation` complains. To be fair, these variables were likely ignored before.

- `kind`: https://github.com/NixOS/nixpkgs/blob/86d24a930dcd8a2a04e44a23bd6fcfabf62c7add/pkgs/development/tools/kind/default.nix#L22
- `promtail`: https://github.com/NixOS/nixpkgs/blob/86d24a930dcd8a2a04e44a23bd6fcfabf62c7add/pkgs/servers/monitoring/loki/promtail.nix#L3-L7
- `slsa-verifier`: https://github.com/NixOS/nixpkgs/blob/86d24a930dcd8a2a04e44a23bd6fcfabf62c7add/pkgs/tools/security/slsa-verifier/default.nix#L20-L21
- `zabbix.agent2`: https://github.com/NixOS/nixpkgs/blob/86d24a930dcd8a2a04e44a23bd6fcfabf62c7add/pkgs/servers/monitoring/zabbix/agent2.nix#L20
