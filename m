From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev-worker nvidia process failing on unstable
Date: Wed, 26 Jun 2024 16:14:29 +0000
Message-ID: <232286.c2192092704@nixpkgs.nixlore.dev>
In-Reply-To: <232286@nixpkgs.nixlore.dev>
References: <232286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232286#issuecomment-2192092704
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out that (one of) the issues was that the compositor was fighting over which card/driver to use, those being the integrated AMD card and the dedicated Nvidia card. After blocking the AMDGPU kernel module it seems to work fine now. Do you have a configuration to replicate the issue with?
