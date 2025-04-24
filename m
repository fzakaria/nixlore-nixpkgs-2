From: "esibun" <esibun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Thu, 24 Apr 2025 19:20:29 +0000
Message-ID: <180175.c2828637422@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2828637422
X-GitHub-Login: esibun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.services.tailscaled.after = ["NetworkManager-wait-online.service"]` stopped working for me today; just had a switch fail on me despite verifying that NetworkManager-wait-online.service was listed in the systemd override file.  The earlier workaround removing `-s` from the ExecStart continues to work fine.

I'm highly suspicious that this has to do with NetworkManager being updated; I'm not sure what dependency caused a rebuild in this particular case, but the NetworkManager hash did change for me between generations.  That might be the trigger to actually reproducing this.
