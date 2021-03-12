From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wget 1.21.1 is broken on macOS
Date: Fri, 12 Mar 2021 15:49:13 +0000
Message-ID: <116035.c797575731@nixpkgs.nixlore.dev>
In-Reply-To: <116035@nixpkgs.nixlore.dev>
References: <116035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116035#issuecomment-797575731
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homebrew seems to have solved this by specifying `--without-included-regex` in the configure options. https://github.com/Homebrew/homebrew-core/pull/68667

From the GNU mailing list:

> Ah, yes, I see that your build uses the flag `--without-included-regex`. That should probably take care of the build failure I'm seeing. Thanks for the tip, Ryan.
>
> The header of regex.c says it's part of glibc, though, so it's no surprise that it leads to build failures on macOS. wget probably shouldn't be using this on non-Linux platforms.

https://lists.gnu.org/archive/html/bug-wget/2021-01/msg00076.html
