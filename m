From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klavaro: 3.11 -> 3.13, espeak support
Date: Fri, 09 Jul 2021 01:33:42 +0000
Message-ID: <129707.c876848185@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707#issuecomment-876848185
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps espeak support should be optional?

If it's available via PATH it'll work and the increase in closure size is fairly significant actually:

429M -> 1.1GB :(. (I think I'm measuring this properly anyway haha)

Even so personally I'd rather just ship it full and make lives easier for folks who want or need it, but dunno.  Seems a little sad to optimize disk space at the cost of accessibility needs of some users, and unfortunately options aren't particularly discoverable.

----

* Yes, it works from PATH if available, FWIW
* if not available the GUI experience can be a little confusing, as it just silently doesn't work.  Console logs a message including this text: "Espeak not installed, so we'll say nothing" but not sure if folks will see that.
