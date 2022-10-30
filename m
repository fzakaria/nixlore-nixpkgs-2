From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: 0.11.6 -> 0.11.7
Date: Sun, 30 Oct 2022 10:00:09 +0000
Message-ID: <182087.c1296195328@nixpkgs.nixlore.dev>
In-Reply-To: <182087@nixpkgs.nixlore.dev>
References: <182087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182087#issuecomment-1296195328
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as far as I understand, the metals-emacs binary was just an artifact to detect the lsp client using metals. The wrapper was just adding the `-Dmetals.client=emacs` that should not be necessary anymore.

So there are two local fixes you can try first:
- Add a simple `metals-emacs` symlink to the metals binary somewhere in your path
- Try to override `eglot-server-programs` for scala-mode (defined [here](https://github.com/joaotavora/eglot/blob/e501275e06952889056268dabe08ccd0dbaf23e5/eglot.el#L215)) to use the metals binary (and then contribute the change upstream maybe) 

I'm not opposed to restore the wrapper if needed but I think we can probably do without.
