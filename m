From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Mon, 06 Jan 2025 06:28:28 +0000
Message-ID: <242084.c2572389022@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-2572389022
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, dang. Apparently I didn't run the tests after my last changes - sorry, that was bad form on my side. Although I did run the test when twiddling the v.default stuff and that did fulfill the test ... if it did that by accident, then I'll need to revisit that test. I'll pick up your changes and double check that.

I'll remove the pre/post options.

[Edit]: Note that I'm personally still on the fence with the pre/post stuff. I guess I dislike splitting up those units of execution in an IMO clobbered way over multiple scripts. I know we rely endlessly on systemd, but it still feels clunky, especially if you want to run things manually for development/debugging.

[Edit]: I'm still removing the pre/post script stuff, but please note that it doesn't provide the diagnosability things as I mentioned: it does show the stage when it breaks. It *doesn't* show the stage if it's silent and gets stuck, so there's also no info how long steps take ... but I guess that's something everyone can put in their pre/post scripts if they want to see this. (Except being able to see the moment when the actual export starts because the unit start log entry will reflect when the unit is started, not when the main process starts)
