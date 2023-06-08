From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable/master. CA cert error
Date: Thu, 08 Jun 2023 06:38:36 +0000
Message-ID: <236561.c1581974175@nixpkgs.nixlore.dev>
In-Reply-To: <236561@nixpkgs.nixlore.dev>
References: <236561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236561#issuecomment-1581974175
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming an error vaguely like the one I'm hitting (and others), the certificate error is likely from `breakpad` trying to upload the "minidump" for Valve to know about problems. You would have to find the error which will be just before `Installing breakpad exception handler for appid(steam)`. If you can, report back with that problem *and* the line, since the line contains the version number (among multiple locations).

I can't guarantee you're hitting the same issue, but there seems to have been some breakage in the latest version of Steam that affects us. On my end, version `1686092969`.

Cross-referencing:

 - https://github.com/ValveSoftware/steam-for-linux/issues/9321#issuecomment-1581566134
 - https://github.com/Jovian-Experiments/Jovian-NixOS/issues/94

* * *

I can confirm that adding `attr` to steam's environment fixes the issue I was hitting.
