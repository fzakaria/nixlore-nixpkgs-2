From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 04 Jul 2024 08:03:59 +0000
Message-ID: <209941.c2208357977@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-2208357977
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to investigate a bit, and I think it is a bug in Kdenlive that occurs only the first time you start it (or if you start it after an order version). I get exactly your issue (with also "add Title clip" greyed like you, which is also something that should not be greyed) if I do:
```
$ rm ~/.config/kdenlive*
$ ./result/bin/kdenlive
```
but if I just close and restart kdenlive, it works again! I will report to kdenlive, but this should not block this PR.

**edit** this might be related to https://bugs.kde.org/show_bug.cgi?id=389794
**edit** I just reported it here https://bugs.kde.org/show_bug.cgi?id=489716
