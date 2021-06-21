From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege-distribution: init at 5.5.0
Date: Mon, 21 Jun 2021 15:18:51 +0000
Message-ID: <127396.c865119400@nixpkgs.nixlore.dev>
In-Reply-To: <127396@nixpkgs.nixlore.dev>
References: <127396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127396#issuecomment-865119400
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mucaho 

> These hard-coded replacements give in my opinion little value compared to the additional complexity of maintaining them.

So, the thing is that those seven lines of not particularly cristal-clear Bash implement a lot of logic in order to understand where the "installation" directory is. We know the correct path statically, so why keep them?
By evicting them all, we are left with a simple launcher that changes directory and launches a Java application with the recommended/mandated flags. Of course the Java command is still horrible and I would really like to have the patience and temper to knock on upstream's door and fix that (together with all those undocumented properties and configuration files full of relative paths and hard-coded strings that make the `cd` necessary in the first place). I think I wanted to have a cleaner launcher script and not have to result to double shellscript wrapping.

I can totally understand your point and I see the choice is debatable, but I really lean towards removing upstream cruft instead of wrapping around it. I just thought this would have been more of a no-brainer to maintain, since that path detection logic is probably not going to change much, and however it changes it will still be useless for us (I suppose).
That script has been touched for the last time more than 2 years ago. The specific annoying piece of logic has been introduced 5 years ago. I think the added maintenance complexity is amortized more than enough.

> The second thing I would like to see addressed is how the desktop icons get created.

Yes, absolutely, I discovered `icoFileToHiColorTheme` from _your_ PR. I didn't modify mine accordingly because I didn't know if i would have been out-merged, plus I thought it could have been perceived as blatant plagiarism to just make mine more appealing to the maintainers.
Please, PR it. I'll be sure to remember it for the next package.

P.S. A shameful thing of mine was outright deleting those console logging configuration lines. Yes, those are bad, I've been lazy there, but I was tired and wanted to conclude the thing, I suppose. I still think we should dispose of them, but instead do it through an orthodox patch.
If you want, PR it. If not, I will as soon as I manage to get the upstream, non-distribution Protege to build. Don't want to also dump fixup PRs into this already overflowing barrel.
