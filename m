From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] apr: add patch for CVE-2021-35940
Date: Thu, 16 Sep 2021 23:34:32 +0000
Message-ID: <138171.c921333078@nixpkgs.nixlore.dev>
In-Reply-To: <138171@nixpkgs.nixlore.dev>
References: <138171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138171#issuecomment-921333078
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - I don't think the _full_ things to do template is useful, but I think parts of it are still useful as a way for people to check things off (e.g. like the "Before merging" checkbox the backport has anyway). For backports, especially things like this where there's just a patch with a small non-API-impacting diff, I tend to just do a smoketest of important downstream packages - although as you point out arguably we should be more rigorous for backports, not less :^)

Honestly, though, we should be aiming to get to a point where if it's not obviously malicious or bad for other reasons we should try to have sufficient automated tests where we can have reasonable confidence about merging things, or coping with the queue of PRs is impractical. Even having passthru.tests be a selection of "important" downstream packages would be useful for expanding the scope of what ofborg would build - e.g. in this case a full nixpkgs-review probably isn't useful because 100s of PHP-depending packages are... not particularly interesting to build for an apr change.

Sorry, that was a bit of a rant :P
