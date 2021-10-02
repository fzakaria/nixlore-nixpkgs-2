From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpd: switch to DynamicUser
Date: Sat, 02 Oct 2021 23:08:58 +0000
Message-ID: <139873.c932832014@nixpkgs.nixlore.dev>
In-Reply-To: <139873@nixpkgs.nixlore.dev>
References: <139873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139873#issuecomment-932832014
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the source code of dhcpd: there is a check for root only when trying to do a setui/setgid, which is not the case here. Also `dhcp.leases` and the pid file seem to be the only files needed by the daemon.
