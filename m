From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sat, 06 Jun 2020 14:31:03 +0000
Message-ID: <89171.c640070203@nixpkgs.nixlore.dev>
In-Reply-To: <89171@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#issuecomment-640070203
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Thanks. I was just researching what to tell them to use, instead of the hardcoded /etc/ path.
Do you know where /etc/ should go so it just works on NixOS?

They currently write it to ``$DESTDIR/etc``, but that ends up trying to  ``mkdir /etc``, so iow a failed build.

When I do:
```nix
  makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
```
it works on NixOS. Is that OK?

I don't seem to need ``installTargets``. Why are you suggesting I use it?
