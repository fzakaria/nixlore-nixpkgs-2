From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.3proxy: fix flakiness
Date: Tue, 01 Sep 2020 10:38:03 +0000
Message-ID: <95752.rc481042515@nixpkgs.nixlore.dev>
In-Reply-To: <95752.patch.0c688868e7a0@nixpkgs.nixlore.dev>
References: <95752@nixpkgs.nixlore.dev> <95752.patch.0c688868e7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95752#discussion_r481042515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
> @@ -134,6 +134,8 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>    };
>  
>    testScript = ''

Any reason not to start the machines simultaneously? It will speed up the test.

```suggestion
  testScript = ''
    start_all()

```
