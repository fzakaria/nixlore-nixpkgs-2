From: "graysonhead" <graysonhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avahi / nssmdns working inconsistently
Date: Sun, 10 Jul 2022 02:37:50 +0000
Message-ID: <180883.c1179642932@nixpkgs.nixlore.dev>
In-Reply-To: <180883@nixpkgs.nixlore.dev>
References: <180883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180883#issuecomment-1179642932
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for fun I swapped out nss-mdns for `v0.15.1` from this repository: https://github.com/lathiat/nss-mdns .

This fixed my issue and also considerably sped up resolution of mdns hostnames.

I'd make a PR to update it right now, but in addition to switching the provider of the package source (I'm not sure if there is any additional review that is needed for this in nixos)  I had to disable the patch made by @r-burns regarding musl support, and I'm not familiar enough with musl to know why it was needed in the first place and if it is still needed with this version.

For context, this is what my current override looks like: https://github.com/graysonhead/nixos-configs/commit/dec05fae021dd9042a68e73f776b47fc91ca290b
