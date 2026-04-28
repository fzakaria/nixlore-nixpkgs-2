From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Plover plugins
Date: Tue, 28 Apr 2026 15:30:32 +0000
Message-ID: <89341.c4336736705@nixpkgs.nixlore.dev>
In-Reply-To: <89341@nixpkgs.nixlore.dev>
References: <89341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89341#issuecomment-4336736705
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gavin (@Pandapip1) and I are fixing the Plover package.

In PR #512484, we made it to prevent the Plover package from crashing on startup, at least on some "Plover-friendly" platforms and desktop environments.

- #512484

The above PR also includes the following renaming and updates:
- Rename Plover 4 package from `plover.dev` to `python3Packages.plover_4` and expose its corresponding Python application to `pkgs/by-name` as `plover_4`.
- Add Plover 5 as `python3Packages.plover_5` and expose as `plover_5`.
- Define `python3Packages.plover` referencing `python3Packages.plover_4` for better plugin backward-compatibility, exposing as `plover` with aliases to `plover.stable` and `plover.dev` that throws error messages to inform users about the renaming.

Gavin is troubleshooting the plugins, and found that [installing the Lapwing All-In-One plugin `plover-lapwing-aio` breaks `plover_5`](https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4323074351).

I hope these progress and findings could inform the Plover-with-plugins wrapper development.

Cc: @tckmn and @evils, who are implementing the wrapper.
