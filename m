From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSHD needs network-online target when listenAddress is configured
Date: Wed, 09 Dec 2020 08:03:22 +0000
Message-ID: <105570.c741604523@nixpkgs.nixlore.dev>
In-Reply-To: <105570@nixpkgs.nixlore.dev>
References: <105570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105570#issuecomment-741604523
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like proposed change did not help, since last nights' auto-upgrade process failed again to start SSHD because ip was not available:
```
Dec 09 04:46:02 vb network-addresses-eth0-start[15292]: adding address x.x.x.252/24... done
Dec 09 04:46:02 vb network-addresses-eth0-start[15292]: adding address x.x.x.251/24... done
Dec 09 04:46:02 vb network-addresses-eth0-start[15292]: adding address x.x.x.250/24... done
Dec 09 04:46:02 vb network-addresses-eth0-start[15292]: adding address x.x.x.249/24... done
Dec 09 04:46:02 vb sshd[15288]: error: Bind to port 22 on x.x.x.250 failed: Cannot assign requested address.
```
