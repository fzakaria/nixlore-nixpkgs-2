From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wake-On-Lan won't work, after poweroff
Date: Mon, 07 Sep 2020 09:32:13 +0000
Message-ID: <91352.c688199647@nixpkgs.nixlore.dev>
In-Reply-To: <91352@nixpkgs.nixlore.dev>
References: <91352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91352#issuecomment-688199647
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked a bit more:
 - I was mistaken, powerUpCommands is included in stage-2 boot so should work for us ; as far as wakeonlan is concerned the easiest fix would be to just switch it from powerDownCommands to powerUpCommands and call it a day. That will run early on boot and after resume which is exactly what I wanted :)
 - I don't think other users of powerDownCommands need things to run preshutdown so the simplest way forward would be to rename it to presleepCommands (to echo resumeCommands) and call it a day - someone who needs powerDownCommands the way it should be can just add it as I suggested (with an extra service on top) the day it becomes necessary.

@yugawara the first point is easy and should not cause any problem, if you want to try by all means go ahead -- I can do it though, please just say.
I'll open a PR for the second point after that gets merged to avoid conflict (doing that first would require editing the same wakeonlan bits as you will need to edit)
