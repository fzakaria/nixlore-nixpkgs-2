From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve makeWrapper's wrapped program naming
Date: Fri, 06 May 2022 13:57:22 +0000
Message-ID: <144981.c1119651692@nixpkgs.nixlore.dev>
In-Reply-To: <144981@nixpkgs.nixlore.dev>
References: <144981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144981#issuecomment-1119651692
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be much better if the executable file kept its real name and was moved somewhere else like `$out/bin/wrapped/progname`.

now you have a new problem:
the dirname has changed, and this can break the app
see https://github.com/NixOS/nixpkgs/issues/142674#issuecomment-950331288

for scripts, it's possible to keep the original file path,
and only patch the shebang line, see my #171689

for binary exe's ... maybe we can patch the loader/interpreter, see https://github.com/NixOS/nixpkgs/issues/150841#issuecomment-995690576
or just keep wrapping the binaries,
either with bash wrappers, or with `makeBinaryWrapper` #124556
