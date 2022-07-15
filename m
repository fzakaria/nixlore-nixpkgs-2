From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: systemd hardening too restrictive
Date: Fri, 15 Jul 2022 15:43:13 +0000
Message-ID: <181573.c1185667366@nixpkgs.nixlore.dev>
In-Reply-To: <181573@nixpkgs.nixlore.dev>
References: <181573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181573#issuecomment-1185667366
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most people probably do not want a CI process to change the clock, hostname, or reboot the system entirely.

:+1:

> In addition to `SystemCallFilter` changes `ProcSubset` should also be changed to `"all"` so that nix does not emit warnings when running.

:+1:

> we should remove them or make them optional

Yes, all this hardening is already available and entirely optional! Every user is free to add anything to `systemd.services.github-runner.serviceConfig` that they want. I understand that NixOS developers are super keen on `systemd` hardening, which is generally good, but for certain applications I just don't think it makes sense to go over the top... or even provide "curated" selections behind 'enableHardening' type flags. CI software is so broad I think we're providing more trouble and confusion than value here.

My personal recommendation for this specific module is to follow what @newAM suggested as a reasonable default and let users decide any hardening they want for themselves. But I'm not the maintainer of this module in NixOS, just a user, so I defer to those who are volunteering their time to maintain this module :bowing_man:
