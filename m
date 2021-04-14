From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 14:43:00 +0000
Message-ID: <119376.c819573009@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819573009
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, tricky. While qutebrowser already has [part of an ELF parser](https://github.com/qutebrowser/qutebrowser/blob/master/qutebrowser/misc/elf.py) for this hack, I'd rather not have to add support for parsing the dynamic section as well...

What about reading it from `/proc/<pid>/maps` instead? From a quick look it seems to show up there (since it's already imported at the point the code runs), and parsing that should be easy enough.
