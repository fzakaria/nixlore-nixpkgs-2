From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing-python: disable line length check
Date: Mon, 22 Mar 2021 14:01:18 +0000
Message-ID: <117219.c804085857@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219#issuecomment-804085857
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to see Nixpkgs have even fewer consistently formatted files.

Then we should establish universally accepted and enforced formatting rules for nix source code. The problem with running black is that what is linted is only indirectly linked with the actual source code:
```nix
{
  testScript = ''
    start_all()
    machine.succeed("touch ${myVar}")
  '';
}
```
Is perfectly acceptable, but if you change `${myVar}` to something long enough `black` will force you to insert a line break and extra indentation which actually hinders consistent formatting in the real source file.

> When does the linter fail? It should fail at script generation time, not at test execution time.

Well script generation is the same as test execution for the most part. The check is performed here: <https://github.com/NixOS/nixpkgs/blob/2af47fc86ac2f57bb3a8ac40ee374fcc3a3bcd4a/nixos/lib/testing-python.nix#L150-L153>
