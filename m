From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Tue, 20 Jun 2023 21:11:39 +0000
Message-ID: <226365.c1599540111@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-1599540111
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint, @jeholliday! I experimented a bit further and found out that the following less permissive setting is enough to make it work for me:

```
networking.firewall.interfaces.podman0.allowedUDPPorts = [ 53 ];
```

(In my case the interface is actually named `podman1`. Don‘t know what determines that name. You can find it with `ip link`.)
