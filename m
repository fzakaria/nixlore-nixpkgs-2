From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Tue, 12 Nov 2024 03:01:43 +0000
Message-ID: <229337.c2469495543@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-2469495543
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That gets me a python interpreter with these two libraries in the `PYTHONPATH` and coincidentally `pylsp` in the `PATH`.
> 
> But it also installs python into my environment and pollutes the python instance with those libraries.
> 
> I kinda want our pylsp package to be an extensible, but otherwise self-contained application.

Seconding this, especially in the specific case of Python development. My editor only had access to the lsp-specific python instance, so it didn't think any of my module imports were valid, which was a very confusing bug to track down.

With the old system that was removed in [this commit](https://github.com/NixOS/nixpkgs/commit/1dfb8fb7a9c7e14cb2de923c0a79a7acafe8598e), it seemed far more trivial to create something that's both self-contained and usable. I don't think we should revert back to this system for numerous reasons, but at least it provided a clear access point to the user.
