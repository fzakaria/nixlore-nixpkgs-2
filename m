From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eukleides: (How) is mktexlsr(.pl) in texlive supposed to be invoked?
Date: Sun, 09 May 2021 09:48:58 +0000
Message-ID: <122118.c835768906@nixpkgs.nixlore.dev>
In-Reply-To: <122118@nixpkgs.nixlore.dev>
References: <122118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122118#issuecomment-835768906
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointers.
I think the situation in `eukleides` is somewhat of a hybrid of the two examples - it includes a script for the user that invokes the LaTeX executable, and it has its own style file and template as well. So I guess the proper solution would be to do a `texlive.combine` with its own style, bring that combined `texlive` in scope and rewrite the script to call that particular `latex` executable.
