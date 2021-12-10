From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system/activation: ShellCheck output files
Date: Fri, 10 Dec 2021 12:00:42 +0000
Message-ID: <149932.c990913378@nixpkgs.nixlore.dev>
In-Reply-To: <149932@nixpkgs.nixlore.dev>
References: <149932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149932#issuecomment-990913378
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should get rid of the issues first and also handle included files?
```
$ shellcheck /run/current-system/activate

In /run/current-system/activate line 59:
    mkdir -m 0755 -p "$mountPoint"
          ^-- SC2174: When used with -p, -m only applies to the deepest directory.


In /run/current-system/activate line 63:
source /nix/store/g4pp1y486prf9hijwrl8afm0w1vkjf47-mounts.sh
       ^-- SC1091: Not following: /nix/store/g4pp1y486prf9hijwrl8afm0w1vkjf47-mounts.sh was not specified as input (see shellcheck -x).

In /run/current-system/activate line 211:
mkdir -p -m 0755 /run/binfmt
         ^-- SC2174: When used with -p, -m only applies to the deepest directory.


In /run/current-system/activate line 231:
mkdir -m 0755 -p /bin
      ^-- SC2174: When used with -p, -m only applies to the deepest directory.

In /run/current-system/activate line 363:
mkdir -m 0755 -p /usr/bin
      ^-- SC2174: When used with -p, -m only applies to the deepest directory.


In /run/current-system/activate line 376:
mkdir -m 1777 -p /var/tmp
      ^-- SC2174: When used with -p, -m only applies to the deepest directory.

```
