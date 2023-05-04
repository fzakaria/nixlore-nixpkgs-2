From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Thu, 04 May 2023 16:57:58 +0000
Message-ID: <229627.c1535085747@nixpkgs.nixlore.dev>
In-Reply-To: <229627@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#issuecomment-1535085747
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny i checked the repl to see which kernel packages 22.11 currently has, and built the ebpf module backward until it failed. Everything from 5.10 and up built fine.

I’m not sure I see any new config to install the ebpf module though in the service module, I think that should be achievable, so the user doesn’t have to go do an extra step.

This should only be installed if ebpf is the chosen process monitor method in the service config 

Edit: My brain is fried, is just including the src in environment.etc conditionally enough to trigger the build before the link?
