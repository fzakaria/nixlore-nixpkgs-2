From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Tue, 18 Jul 2023 21:49:04 +0000
Message-ID: <218020.c1641039058@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#issuecomment-1641039058
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> requested review from Ma27 and RaitoBezarius and removed request for Ma27  yesterday

huh?

Anyways sorry, this completely slipped from my radar, unfortunately the last round of changes happened right when I was moving to a new flat :upside_down_face: 

> Tested on a test virtual machine, no problems with avatars

This is __not__ what I meant. I meant an automated test in `nixos/tests`.

Generally it's probably reasonable to implement a VM test to make sure we have something that breaks (and reminds us to fix the config), especially in this case misconfigurations easily land in master unnoticed.

> But considering that @Ma27 reacted with a thumbs-up (+1) to #218020 (comment), I can only assume I am the only one with those concerns.

Please refrain from assuming what my intention is and ask directly. This was mostly a matter of understanding what this was about.

That being said, you have a point here: I think that `nginx` configurations are OK if non-trivial things are needed to get an application running (_cough_ Nextcloud _cough_), but in this case 99.9% of the time a simple `proxyPass = "localhost:3000";` is sufficient and I'm starting to wonder if it's not good enough to let people implement those additions outside of this module in their deployment.
