From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege-distribution: init at 5.5.0
Date: Mon, 21 Jun 2021 21:44:54 +0000
Message-ID: <127396.c865365527@nixpkgs.nixlore.dev>
In-Reply-To: <127396@nixpkgs.nixlore.dev>
References: <127396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127396#issuecomment-865365527
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, the thing is that those seven lines of not particularly cristal-clear Bash implement a lot of logic in order to understand where the "installation" directory is. We know the correct path statically, so why keep them?
By evicting them all, we are left with a simple launcher that changes directory and launches a Java application with the recommended/mandated flags. 
> [...]
> I think I wanted to have a cleaner launcher script and not have to result to double shellscript wrapping. 
> [...]
> Right, now that I think about it, maybe all those `sed`s should at least be `patch`es.
> Sorry, I have been too much of a minimalist and disregarded the inherently self-documenting nature of diffs.

Your motivation for the removal of these lines makes sense and that's an excellent idea to use patches, they are also commonly used in other packages and as you said, are self-documenting. Much better than current approach 👍 

---

If it's not too much of an ask, I would kindly suggest to submit a PR with the patch-based solution, as you know best which lines to remove.
If you see a good reason to remove console logging then do so as well in that patch (I currently don't understand the motivation behind this).

For the sake of simplicity I suggest to include the `icoFileToHiColorTheme` method in your PR as well.
Thanks for the consideration though, I care only about having the feasibly "best" solution in the repo 👍
