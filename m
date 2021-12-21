From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: separateDebugInfo causes impurity (ca-derivations)
Date: Tue, 21 Dec 2021 10:49:42 +0000
Message-ID: <151475.c998675561@nixpkgs.nixlore.dev>
In-Reply-To: <151475@nixpkgs.nixlore.dev>
References: <151475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151475#issuecomment-998675561
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think this is not the build path, but the output path that leaks into the build id (since it's in the rpath of the so, at least). The output path is rewritten after generating the build id. I wonder if setting that ffile-prefix-map option would help here. I'll try it out.

I might need to add some more examples of where this is relevant and where it isn't (or try to explain it better).
