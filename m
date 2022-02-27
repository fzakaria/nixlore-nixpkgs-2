From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.3.1 -> 4.3.2
Date: Sun, 27 Feb 2022 00:12:14 +0000
Message-ID: <157073.c1052830692@nixpkgs.nixlore.dev>
In-Reply-To: <157073@nixpkgs.nixlore.dev>
References: <157073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157073#issuecomment-1052830692
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't get it to start, I have the same issue before this new version though. I am trying to run with `./result/bin/xpra start --daemon=no --fake-xinerama=no --bind-tcp=127.0.0.1:10000`
> 
> I think this is the main error `parse_vt_settings: Cannot open /dev/tty0 (Permission denied)`

@mvnetbiz

Bisected to https://github.com/Xpra-org/xpra/commit/590fe654f518d917b86964300da53b43cbd8a19b. Reverting seems to still work on top of 4.3.2. I don't have any more input than that. I have not investigated further *why and how* it breaks.
