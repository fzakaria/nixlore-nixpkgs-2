From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.3 initrd.network.ssh Dropbear does not find SSH host key
Date: Wed, 12 Aug 2020 12:34:46 +0000
Message-ID: <95166.c672843971@nixpkgs.nixlore.dev>
In-Reply-To: <95166@nixpkgs.nixlore.dev>
References: <95166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95166#issuecomment-672843971
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm why are both `systemd-boot` and `grub` enabled? Which one is used as boot-loader? It might be possible that you're booting through `grub`, but have a few settings internally declared due to `systemd-boot` being enabled (e.g. `systemd-boot` sets `boot.loader.supportsInitrdSecrets` to `true`).
