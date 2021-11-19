From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define per-interface hostnames with networkd backend
Date: Fri, 19 Nov 2021 16:03:14 +0000
Message-ID: <146566.c974198395@nixpkgs.nixlore.dev>
In-Reply-To: <146566@nixpkgs.nixlore.dev>
References: <146566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146566#issuecomment-974198395
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it feels like `systemd.network` options are ignored in case I use [`useNetworkd`](https://search.nixos.org/options?channel=unstable&show=networking.useNetworkd&from=0&size=50&sort=relevance&type=packages&query=useNetworkd). Seems like it only works for [`systemd.network.enable`](https://search.nixos.org/options?channel=unstable&show=systemd.network.enable&from=0&size=50&sort=relevance&type=packages&query=systemd.network), which is a different option and it's just something allowing to define systemd  configs through nix expressions, while `useNetworkd` option supports generic NixOS network definitions.

I don't want to rely on `systemd.network` options because I like the backend-abstract NixOS approach.
