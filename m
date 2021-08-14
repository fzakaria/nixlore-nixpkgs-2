From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: fix the share/man symlink on darwin
Date: Sat, 14 Aug 2021 07:16:53 +0000
Message-ID: <133806.c898857970@nixpkgs.nixlore.dev>
In-Reply-To: <133806@nixpkgs.nixlore.dev>
References: <133806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133806#issuecomment-898857970
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on darwin and I don't get this failure without the PR, I even added some noop change to the derivation to build it locally. On big sur and `nix (Nix) 2.3.12`, maybe that collision check was added in a later version of nix?
Anyway I did verify that `share/man` is a broken relative link pointing to `zulu-11.jdk/Contents/Home/man` without this PR, and that with this PR the link is `../zulu-11.jdk/Contents/Home/man`, which is correct and points to the directory containing `man1`.

Thanks for fixing!
