From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Avoid including both the wrapped and unwrapped versions.
Date: Mon, 07 Jun 2021 09:35:46 +0000
Message-ID: <125669.c855773815@nixpkgs.nixlore.dev>
In-Reply-To: <125669@nixpkgs.nixlore.dev>
References: <125669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125669#issuecomment-855773815
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, this creates `share/man/man`... so it would seem better to simply remove this piece of code.

I do not think so, as `man` does not exist in the target directory. `ln -s` will not create a directory to store a symbolic link in it, it would if the man directory existed.

Also this code is used a few lines above to handle icons.

edit: Oh …, so the man directory is already cloned using the previous command … I'll update my patch by removing this line.
