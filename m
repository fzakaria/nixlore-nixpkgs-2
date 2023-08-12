From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd.service is restarted when activating the system config?
Date: Sat, 12 Aug 2023 19:05:25 +0000
Message-ID: <92764.c1676058065@nixpkgs.nixlore.dev>
In-Reply-To: <92764@nixpkgs.nixlore.dev>
References: <92764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92764#issuecomment-1676058065
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does the libvirtd unit have the `--timeout` argument in the first place? The [comment](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/libvirtd.nix#L360C17-L360C61) says `# from ${libvirt}/var/lib/sysconfig/libvirtd`, but I can't find such a file.
Is it so that with socket activation, the daemon will shut down when not in use? In that case, `libvirtd.service` should _only_ be started by the associated socket units (shouldn't be `WantedBy=multi-user.target`).
