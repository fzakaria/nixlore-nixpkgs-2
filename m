From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd: notification scripts are broken
Date: Sat, 06 Aug 2022 20:09:44 +0000
Message-ID: <185095.c1207275945@nixpkgs.nixlore.dev>
In-Reply-To: <185095@nixpkgs.nixlore.dev>
References: <185095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185095#issuecomment-1207275945
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the `enableMail` set to true for [`pkgs.smartmontools`](https://github.com/NixOS/nixpkgs/blob/168d1c578909dc143ba52dbed661c36e76b12b36/pkgs/tools/system/smartmontools/default.nix#L5) (or `pkgs.zfs`, which also overrides it for `pkgs.smartmontools`)? `--with-scriptpath` is correctly specified in that case. Is `PATH` set in `smartd_warning.sh`? It should be located in `$NIX_STORE/$HASH-smartmontools-7.3/etc/smartd_warning.sh`.
