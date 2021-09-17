From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.r2pipe: fix hanging test
Date: Fri, 17 Sep 2021 15:09:34 +0000
Message-ID: <138291.rc711139974@nixpkgs.nixlore.dev>
In-Reply-To: <138291.patch.6456fd823497@nixpkgs.nixlore.dev>
References: <138291@nixpkgs.nixlore.dev> <138291.patch.6456fd823497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138291#discussion_r711139974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/r2pipe/default.nix b/pkgs/development/python-modules/r2pipe/default.nix
> @@ -38,7 +38,6 @@ buildPythonPackage rec {
>      import r2pipe
>      r2 = r2pipe.open('${coreutils}/bin/ls')
>      r2.cmd('a')
> -    r2.quit()

This reads forever on some file descriptor.
