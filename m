From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build EBPF module for opensnitch, at present selecting the ebpf monitor method fails.
Date: Tue, 02 May 2023 14:37:47 +0000
Message-ID: <227294.c1531598316@nixpkgs.nixlore.dev>
In-Reply-To: <227294@nixpkgs.nixlore.dev>
References: <227294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227294#issuecomment-1531598316
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Slime90 thank you for your thoughts about this. 

I would suggest packaging at in a new file inside the opensnitch directory, for example `pkgs/tools/networking/opensnitch/module.nix`.

Really don't know yet how these kernel modules are packaged in Nix but it would be nice if it would choose the correct kernel headers and sources.

We could install this module by default or only if its configured in the module. This might also depend on how other packages are doing this.

Maybe we don't have to place it in `/etc` and could configure OpenSnitch to look at an other directory for the module.
