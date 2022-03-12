From: "Anillc" <Anillc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add reload support
Date: Sat, 12 Mar 2022 16:48:23 +0000
Message-ID: <151192.c1065916884@nixpkgs.nixlore.dev>
In-Reply-To: <151192@nixpkgs.nixlore.dev>
References: <151192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151192#issuecomment-1065916884
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Linking relevant conversation here: [#151241 (comment)](https://github.com/NixOS/nixpkgs/pull/151241#discussion_r772444301)

I just ran into a situation where the binary was changed.

<https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/bird.nix#L69>

The bird has its reload function so there is reloadIfChanged in the service definition. When the binary updated and I deployed them to my machines, I found my birds are not restarted (The location of new birds' bird.ctl had changed but the birds were stil running with old bird.ctl).
