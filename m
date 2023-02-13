From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 13 Feb 2023 07:36:37 +0000
Message-ID: <169116.c1427477575@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#issuecomment-1427477575
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from openvpn, the only other thing not implemented is `boot.initrd.network.flushBeforeStage2`, which defaults to `true`. Now, I can see the value in this, and I understand why it was made the default originally, but `systemd-networkd` has no way of bringing every interface down on service stop (as far as I can see; please double check me). Upstream seems to consider it desirable to keep interfaces configured across stages. Can I just throw in a warning or something about this and call it a day? Or do we want an actual solution for this option, especially considering the present version of this branch is in conflict with the default of the nixos option?
