From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metals: 0.11.6 -> 0.11.7
Date: Sat, 29 Oct 2022 22:50:18 +0000
Message-ID: <182087.c1296009442@nixpkgs.nixlore.dev>
In-Reply-To: <182087@nixpkgs.nixlore.dev>
References: <182087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182087#issuecomment-1296009442
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tomahna could you help me figure out an issue I got with eglot configuration from Doom emacs?

I tried to enableit instead of 'lsp-mode' and got an error:
`?\205\0\307\310\311 \")\207" [#<buffer build.sbt> (#0) eglot--managed-mode remove-hook post-command-hook nil buffer-live-p apply eglot--connect eglot--guess-contact] 4]): (file-missing "Searching for program" "No such file or directory" "metals-emacs")
`
It seems that it still tries to find "metals-emacs" binary which was removed with this MR
and documentation on metals site https://scalameta.org/metals/docs/editors/emacs#eglot also references "metals-emacs"

My guess I could try to override metals package locally (in my nix shell) for it to add previously existing `metals-emacs` binary to the PATH, or read the article you linked and try to fix upstream eglot to learn to configure pure "metals" binary?
