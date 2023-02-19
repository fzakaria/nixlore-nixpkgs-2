From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: split C++ library into separate output
Date: Sun, 19 Feb 2023 12:22:14 +0000
Message-ID: <216534.c1435974610@nixpkgs.nixlore.dev>
In-Reply-To: <216534@nixpkgs.nixlore.dev>
References: <216534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216534#issuecomment-1435974610
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the c++ output does not give access to the headers, though:
```
nix-shell --pure -I nixpkgs=./nixpkgs -p mpdecimal.cxx

[nix-shell:~/.cache/nixpkgs-review/pr-216534-1]$ g++ /tmp/pi.cc
/tmp/pi.cc:36:10: fatal error: decimal.hh: No such file or directory
   36 | #include "decimal.hh"
      |          ^~~~~~~~~~~~
compilation terminated.
```

Also what do you think about adding a libmpdecimalxx alias ?
