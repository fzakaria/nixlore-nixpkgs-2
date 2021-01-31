From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 16:14:18 +0000
Message-ID: <111375.c770406344@nixpkgs.nixlore.dev>
In-Reply-To: <111375@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#issuecomment-770406344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there was an attempt to make the fixed-output-derivations a little more ergonomic in https://github.com/NixOS/rfcs/pull/84 . However, once you make a content addressed derivation more than just it's content.... then you have issues when you want to have alternate sources, and a few other issues.

For now, the rule of thumb is just to make the sha invalid, and take what nix says it wanted. As there's also other issues like if the content is packed or unpack (fetchFromGithub will unpack the source) which will also not align with `nix-prefetch-url`.
