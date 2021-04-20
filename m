From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 20 Apr 2021 15:07:14 +0000
Message-ID: <97362.c823351379@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-823351379
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you still have the error for reference? (mostly curiosity on my part)

And I guess yes, ideally not reinvent the wheel by recreating two services ourselves, but I'm afraid I don't really know of a magic place that would cover both.
I guess the second best would be powerManagement.resumeCommands instaed of powerUpCommands (that only covers after-resume-from-sleep/hibernation/etc) plus an extra service after network like you've done, that will cover both usecases.

Although err now I'm looking at it again it doesn't have any wantedBy/requiredBy so I can't say I'm confident it actually works, would need testing somewhere that can suspend freely, I don't have anywhere to...


At this rate though it might be simpler to just define a systemd service like you did yourself and put it in multi-user.target after network.target and in wantedBy sleep.target after sleep.target; will need testing but that should work to just list both in after and wantedBy in a single service...
