From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpython: add separateDebugInfo v2
Date: Sat, 20 Feb 2021 13:28:02 +0000
Message-ID: <110893.rc579657329@nixpkgs.nixlore.dev>
In-Reply-To: <110893.rc579652311@nixpkgs.nixlore.dev>
References: <110893@nixpkgs.nixlore.dev> <110893.rc579652311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110893#discussion_r579657329
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cpython-gdb.nix b/nixos/tests/cpython-gdb.nix
> @@ -0,0 +1,32 @@
> +import ./make-test-python.nix ({ pkgs, ... }:

Interesting. I had not discovered those tests. The reason I initially gravitated towards nixos tests is firstly I wasn't sure whether ptrace would work inside nix's sandbox, secondly I thought "at least we're only running it once", and of course only on a platform I know it should work for (`separateDebugInfo` isn't a thing on e.g. macos AFAIK).

I'll take a look at whether adding it to `integrationTests` in that file works out. Of course it will have to restrict itself to cpython & linux..
