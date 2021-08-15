From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Sun, 15 Aug 2021 17:28:44 +0000
Message-ID: <112921.c899085162@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-899085162
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nessdoor Your progress looks similar to mine. I also tried the FHS approach, and I'm honestly kinda impressed you made it so far as to get Yarn working. I guess I've just not had the cognitive bandwidth to wrap my head around Bazel enough to use the Tweag rules.

I haven't worked on this since… June, so my memory's a bit fuzzy, but as I recall I only ended up copying the `fluent.proto` into the repository because it seemed the way it's handled would change in `2.1.45` so figuring out how that's done by hand didn't seem worth the effort.

The main thing that should really be improved (other than my terrible uncommented Bash) is the line

```
cp -rv ${anki-bin}/bin/aqt_data/web $pp/aqt/data/web
```

I remember spending a bunch of effort trying to figure out how those files are built, but I was also just trying to solve a problem, and this solved my problem. It's quite clearly unacceptable as a real solution, though.

Oh, since I don't think I actually have a license on that repo yet, let me just state for the record that to the extent possible under law, I've licensed the `pkgs/anki` subdirectory CC0 and waived all copyright and related or neighboring rights to the `pkgs/anki` subdirectory. Just in case anyone's concerned, I'll fix that properly later.
