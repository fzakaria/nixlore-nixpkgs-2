From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In some cases, enabling networkd will break in-initrd network
Date: Mon, 01 Jan 2024 00:13:46 +0000
Message-ID: <157034.c1873064400@nixpkgs.nixlore.dev>
In-Reply-To: <157034@nixpkgs.nixlore.dev>
References: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034#issuecomment-1873064400
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bouk The problem in this case is that interfaces are configured manually with `systemd.network.networks`, rather than with `networking.interfaces`. In the latter case, it would work with either scripted or systemd network. But if you just manually configure interfaces with NixOS's networkd options, then no, neither initrd implementation will automatically configure those interfaces. But, at least it's easier with systemd initrd, since you can just do `boot.initrd.systemd.network = config.systemd.network;`
