From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: compile optimized assembly code for x86_64
Date: Mon, 31 Jan 2022 15:14:43 +0000
Message-ID: <157305.c1025870034@nixpkgs.nixlore.dev>
In-Reply-To: <157305@nixpkgs.nixlore.dev>
References: <157305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157305#issuecomment-1025870034
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Minor thing. I suggest you introduce a `useUasm = stdenv.isx86_64;` variable and do the conditionals based on that instead. It communicates intent better as _technically_ you set `MY_ASM=uasm` because you want to use `uasm` - not because you're on 64bit Linux .

Done. Had to refactor some parts of the code, otherwise the `platformSuffix` would look very strange with a `if useUasm then "_x64"`. At least, in case there are more platforms that have assembly optimization in the future, it should be easier to support now.
