From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 27 Oct 2020 20:10:42 +0000
Message-ID: <101796.c717510079@nixpkgs.nixlore.dev>
In-Reply-To: <101796@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#issuecomment-717510079
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`value is a set while a list was expected` at `libticalcs2/default.nix:47:33`
Why does this line fail? `platforms = with platforms; linux ++ darwin;`
There is the same line in every other file!
I tested reverting this line on this file to `platforms = platforms.linux ++ platforms.darwin;`, and everything works!
WTF????

Firstly, it means the same thing.
Secondly, there are these `with platforms;` on every other file, and they work.

Either I'm blind or this is a bug with nix.
