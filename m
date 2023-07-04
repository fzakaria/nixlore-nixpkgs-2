From: "DimitriPapadopoulos" <DimitriPapadopoulos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 17:11:42 +0000
Message-ID: <231038.c1620549912@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620549912
X-GitHub-Login: DimitriPapadopoulos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, google.com is a bad example, because it has both IPv4 and IPv6 addresses, and openfortivpn does not support IPv6 (https://github.com/adrienverge/openfortivpn/issues/112):
- Only IPv4 traffic is routed through the tunnel.
- IPv6 traffic cannot be routed through the tunnel, in your case it's probably (poorly) routed outside the tunnel after some timeout.
- Because of that, there's a risk of creating a bridge between the protected internal IPv4 network and IPv6 internet.

In any case, experiment with IPv4 addresses to start with.
