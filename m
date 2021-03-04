From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Thu, 04 Mar 2021 18:26:13 +0000
Message-ID: <93629.c790829919@nixpkgs.nixlore.dev>
In-Reply-To: <93629@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#issuecomment-790829919
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I find it more secure to not rely on upstream's knowledge and choices of security
> 
> Alright, well as long as you know more about this software than developers of it do I completely support you 👍

Of course I don't. But I would argue that even though developpers' intimate knowledge of their software may be useful to speed up elucidating all the permissions the software needs to have, and required in some cases, what matters most is knowledge of systemd/Linux and being concerned about security above other concerns. That is to say:
1. **Be knowledgeable and used to configure systemd services and Linux's hardening options** (capabilities, seccomp, sysctl, namespaces, apparmor, ...). Knowledges which are not necessary for the developpers to develop their software nor have a working-enough systemd service. Hence they may just not have it nor want to acquire/maintain it. As examplified here by upstream's `User=nobody` and `CapabilityBoundingSet=CAP_NET_BIND_SERVICE`.

2. **Put security in a priority high enough** to take the time to harden the service and have the will to make the usability and portability trade-offs required. For that matter I am personnally just not willing to go down a road hoping that each upstream (nor even each NixOS module's maintainers) holds security in such high priority. And I would prefer to have this concern handled by a dedicated security team acting transversaly accross all NixOS.

> I do find it unfortunate that other distributions won't be able to benefit from our (the NixOS community, a group of people generally keen on pushing the bar for security, as you mentioned) knowledge and efforts, though.

I agree, and I'm not arguing against someone taking now time to argue with upstream to push some of those options, and this could be one of the secondary objectives of such NixOS security team. I'm just saying that concerning that software I'm exhausted and that:
> The more I'm willing to do is to mention those settings to upstream to let it take what it wants on its own
