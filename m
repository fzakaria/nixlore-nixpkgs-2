From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman, podman: switch to `netavark` network stack
Date: Mon, 12 Dec 2022 12:49:38 +0000
Message-ID: <199965.c1346440590@nixpkgs.nixlore.dev>
In-Reply-To: <199965@nixpkgs.nixlore.dev>
References: <199965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199965#issuecomment-1346440590
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I'm thinking that we could keep network backend configurable.

This has been discussed previously, see: https://github.com/NixOS/nixpkgs/pull/160410#issuecomment-1051415528.

Maintaining two implementations in tree is a hassle, the UX is bad with needing to reset podman between them and CNI config is just json. 

People can set `network.network_backend = cni` and write their own config to `/etc` if they want to, this just means they lose a bit of sugar.
