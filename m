From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Wed, 02 Nov 2022 15:16:26 +0000
Message-ID: <199024.c1300650034@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1300650034
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the xorg config needs to be set in a specific way to configure the NVIDIA card.  In this case it's choosing to be ready for reverse prime.  I've read that which one it chooses by default is dependent on what BIOS wants.  Either way, I'm fairly confident you'll need to enable this option if you want to use prime sync. It configures xorg in the way that is necessary. https://search.nixos.org/options?channel=22.05&show=hardware.nvidia.prime.sync.enable&from=0&size=50&sort=relevance&type=packages&query=nvidia+sync
