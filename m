From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Sun, 07 Jun 2020 20:31:28 +0000
Message-ID: <89769.c640275390@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-640275390
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the right way to address this is to rather build a wrapper shared object which `NEED`s `libncurses` and then exports its contents.

Another more hacky solution would be to rather copy `libncurses.so` and `patchelf` it to give it the expected `soname`.
