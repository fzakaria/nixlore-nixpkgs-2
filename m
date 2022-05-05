From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram should not move script files. instead, patch shebang lines
Date: Thu, 05 May 2022 23:41:03 +0000
Message-ID: <171689.c1119141965@nixpkgs.nixlore.dev>
In-Reply-To: <171689@nixpkgs.nixlore.dev>
References: <171689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171689#issuecomment-1119141965
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `makeBinaryWrapper` fixes the issues presented here: python would fail trying to load an ELF file instead of a Bash script.

I'm not in favour of introducing more hacks (certainly not polyglot scripts) into our general wrapping machinery and I think patching broken programs individually is fine, but take that with a grain of salt as I haven't really been near the Python ecosystem.

Ideally a file should be either an opaque executable that can be wrapped without care, or a language-specific file. When a file is used as both I'd argue that's a layer violation that should be fixed upstream.

Obligatory mention of https://github.com/NixOS/rfcs/pull/75 although I have no idea whether it would solve this.
