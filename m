From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package wg-add.sh script
Date: Thu, 31 Mar 2022 19:36:08 +0000
Message-ID: <116679.c1085021508@nixpkgs.nixlore.dev>
In-Reply-To: <116679@nixpkgs.nixlore.dev>
References: <116679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116679#issuecomment-1085021508
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream PR for native flannel wireguard (linked above) is merged and released, woo!

However, k3s is still not quite using it. The upstream k3s setup still uses wg-add.sh + the flannel "extension" type, not the flannel "wireguard" type: https://github.com/k3s-io/k3s/blob/313aaca547f030752788dce696fdf8c9568bc035/pkg/agent/flannel/setup.go#L69-L76

The main downside this has is dual-stack support: https://github.com/k3s-io/k3s/issues/4364

I think we have two options for this issue:

1. Wait on upstream k3s (and possibly help upstream) to use the native flannel wireguard setup, which is better
2. Package wg-add.sh now, and understand that it has no dual-stack support and may need to be updated soon with upstream changes

Given my reading of https://github.com/k3s-io/k3s/pull/4365, it sounds like switching between the wg-add.sh extension setup and the native wireguard support will be a breaking change, and it also sounds like it's pretty imminent, so maybe it's easier to just wait a little longer on that.
