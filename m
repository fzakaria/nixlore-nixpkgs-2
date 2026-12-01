From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Underscores in `networking.hostName` leads to `nixos-rebuild switch` breaking X11 session
Date: Tue, 01 Dec 2026 17:33:40 +0000
Message-ID: <138962.c7319493112@nixpkgs.nixlore.dev>
In-Reply-To: <138962@nixpkgs.nixlore.dev>
References: <138962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138962#issuecomment-7319493112
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell since we ~[now set the hostName with systemd using /etc/hostname](https://github.com/NixOS/nixpkgs/blob/9233e6161027c337adf4d9d691c3c816b05da690/nixos/modules/tasks/network-interfaces.nix#L1822-L1826) it [means that _ are silently dropped from the hostname](https://github.com/systemd/systemd/blob/63511d7283d7d0e2a2fc28075481afaf1a7be8f5/src/basic/hostname-util.c#L129) due to _ not passing [valid_ldh_char](https://github.com/systemd/systemd/blob/63511d7283d7d0e2a2fc28075481afaf1a7be8f5/src/basic/hostname-util.c#L41) so there can be a mismatch between the actual hostname and the one systemd sets
