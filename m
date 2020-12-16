From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Wed, 16 Dec 2020 15:58:22 +0000
Message-ID: <105243.c746529449@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-746529449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I am not sure what @Ericson2314 means. Avoiding hard-wrapping is precisely what makes nice diffs possible. Most programs will highlight changed words on single line (git diff can do it too with https://github.com/so-fancy/diff-so-fancy) but not many can do that across hard wrapping changes.

As an alternative to prettier, we could use `pandoc -f markdown -t markdown+fenced-code-blocks --wrap none doc/foo.md`. Unlike prettier, it supports many markdown extensions like admonitions. Though it adds several spaces after “bullets”, which is ugly IMO. It is quite nice code base so we could even extend it to support _one-sentence-per-line_ wrapping if we decide this is something we want but then we would have to deal with Markdown’s indentation quirks.
