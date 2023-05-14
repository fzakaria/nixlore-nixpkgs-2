From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotool: init at 1.3
Date: Sun, 14 May 2023 12:30:52 +0000
Message-ID: <230342.c1546889298@nixpkgs.nixlore.dev>
In-Reply-To: <230342@nixpkgs.nixlore.dev>
References: <230342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230342#issuecomment-1546889298
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `postInstall` you also install https://git.sr.ht/~geb/dotool/tree/master/item/dotoold and https://git.sr.ht/~geb/dotool/tree/master/item/dotoolc . Both of there are pointing to `/bin/echo` , which does not exist on NixOS. Also at the end `dotoold` refers to `dotool` which may not exist if you run this from nix-shell. 

Maybe we should patch the `/bin/echo` to `echo` and the `dotool` inside of `dotoold` into `$out/bin/dotool`.
