From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add postResumeCommands option
Date: Thu, 25 Jul 2024 19:25:53 +0000
Message-ID: <240651.c2251246735@nixpkgs.nixlore.dev>
In-Reply-To: <240651@nixpkgs.nixlore.dev>
References: <240651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240651#issuecomment-2251246735
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for injecting code into stage1 after resume handling is complete. This is for code that is post device setup, but should only run after attempting to resume. Naming matches other options.

I use this to delete my root subvolume. Should be done on boot after devices, but not if we are waking from hibernate. Using postDeviceCommands runs the hook, and then after resumes to a system using that deleted subvolume...

The hooks aren't conditional, they just let you insert code between stage1 phases.
