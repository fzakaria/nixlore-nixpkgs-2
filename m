From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash 4.4 fails to cross-compile for Windows (pkgsCross.mingwW64.bash)
Date: Mon, 12 Apr 2021 05:17:45 +0000
Message-ID: <119206.c817487418@nixpkgs.nixlore.dev>
In-Reply-To: <119206@nixpkgs.nixlore.dev>
References: <119206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119206#issuecomment-817487418
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Looking further, I believe that bash's configure is doing this bad define because `sys/socket.h` is missing](https://github.com/bminor/bash/blob/bash-4.4/config.h.in#L351-L352)..which is a POSIX header, so it makes sense it isn't present for mingwW64

Maybe the issue here isn't bash but rather the fact that I'm trying to build it to begin with?
