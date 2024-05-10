From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 10 May 2024 08:53:28 +0000
Message-ID: <199024.c2104217771@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2104217771
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As i understand if you want to use the external outputs you have two option, offload or prime output. Prime output would mean that everything is rendered on the dgpu, as to whether its more stable, ~~I dont recall~~ it is apparently, look up i made a comment about it. If you can, id recommend switching to nouveau, theyre planning to support older gpus as much as possible and since you only plan to use it for output it should be fine. If you do need some performance out of it, you can manually reclock it by changing the pci powerstate which affects the whole thing as far as i understand it. If you do decide to go down the nouveau route, i recommend joining the nouveau IRC channel and then trying it out and reporting what you run into.
