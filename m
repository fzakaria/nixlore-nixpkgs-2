From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: split dns with systemd-resolved + tailscale stop working after a deploy
Date: Tue, 14 Sep 2021 17:05:25 +0000
Message-ID: <104414.c919344424@nixpkgs.nixlore.dev>
In-Reply-To: <104414@nixpkgs.nixlore.dev>
References: <104414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104414#issuecomment-919344424
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has to do with a race condition where Tailscale starts *after* systemd-resolved, which makes Tailscale DNS unreachable by the time systemd-resolved wanted to use it as default, but instead fall back to whatever DNS your system may have. In your case, however, there might have been none.

A solution would be to just restart systemd-resolved whenever Tailscale starts, but that seems hacky. After all, it should have worked out-of-the-box, but with more complex [usage][danielphan2003-networkd-config] like I have, maybe using that [hack][tailscale-resolved-race-condition-hack] is reasonable enough. See [this][tailscale-overlay] for more info.

EDIT: maybe using `tailscale up --accept-dns=false` is correct, because systemd-resolved *is* the local DNS server already https://github.com/tailscale/tailscale/issues/2170#issuecomment-864480447.

EDIT 2: Currently trying out https://github.com/Xe/nixos-configs/blob/master/common/tailscale.nix#L40, maybe that will help

[danielphan2003-networkd-config]: https://github.com/danielphan2003/flk/blob/48e4d1080b/nixos/profiles/network/networkd/default.nix
[tailscale-resolved-race-condition-hack]: https://github.com/danielphan2003/flk/blob/48e4d1080b/nixos/profiles/network/tailscale/default.nix#L33
[tailscale-overlay]: https://github.com/danielphan2003/flk/blob/48e4d1080b/overlays/tailscale.nix
