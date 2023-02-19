From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-02-15
Date: Sun, 19 Feb 2023 23:54:35 +0000
Message-ID: <216499.c1436136063@nixpkgs.nixlore.dev>
In-Reply-To: <216499@nixpkgs.nixlore.dev>
References: <216499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216499#issuecomment-1436136063
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a look at ibus.

Update (1): The problem seems to be that the build needs to launch D-Bus (yes, the build, not the tests). `dbus-launch` fails because no machine-id is set (of course). ibus acknowledges this by setting `DBUS_FATAL_WARNINGS`; I guess that used to work to get around the lack of machine-id, but for some reason it stopped working now.

Update (2): It seems that, although the build calls `dbus-launch`, it does not actually _use_ D-Bus, so we can rip that part out. It's late here, but I'll have a patch in the morning that should fix the build.
