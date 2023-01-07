From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bupstash, httm, rustpython: unbreak on x86_64-darwin
Date: Sat, 07 Jan 2023 10:35:30 +0000
Message-ID: <209065.c1374434901@nixpkgs.nixlore.dev>
In-Reply-To: <209065@nixpkgs.nixlore.dev>
References: <209065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209065#issuecomment-1374434901
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Can you figure out how long is the command line? I am wondering whether we are tripping on ARG_MAX or stack size (ulimit -s).

Not sure how is it on Darwin but SO says that "On Linux, the maximum amount of space for command arguments is 1/4th of the amount of available stack space. So, a solution is to increase the amount of space available for the stack." - from https://unix.stackexchange.com/a/45584
