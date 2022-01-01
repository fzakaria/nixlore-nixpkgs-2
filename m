From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: start after network is online
Date: Sat, 01 Jan 2022 09:36:43 +0000
Message-ID: <153052.c1003532939@nixpkgs.nixlore.dev>
In-Reply-To: <153052@nixpkgs.nixlore.dev>
References: <153052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153052#issuecomment-1003532939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it crash or retry if dns is not available? Usually it's an anti-pattern to depend on the online target: https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
It would be better if nebula could be set up to cope with temporary network failures, which is to be expected especially in mobile setups. There is no guarantee that there DNS will work when the network online target is reached.
Also some users might not depend on DNS and would prefer to have their VPN set up as soon as possible during boot.
The network-online however might be never reached in some cases - leaving the system without a VPN which can be bad.
