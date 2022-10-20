From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Oct 2022 08:00:37 +0000
Message-ID: <155851.c1285105292@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1285105292
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar looking at imported.nix, it seems individual packages are split up into their constituent systems, each available as top-level packages in nix. E.g. `cl-async-util` and `cl-async-base`, which are basically local to `cl-async`, are both exposed alongside it. Do you know why this is? I can't import them via e.g. quicklisp; they show up in `(ql:system-apropos "cl-async")` but if you try to `(ql:quickload "cl-async-util")` you get an error.

It seems to be these packages in particular that cause grief, so I was wondering what the rationale was for making them all top-level, nix managed dependencies.
