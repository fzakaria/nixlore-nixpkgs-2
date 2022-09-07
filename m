From: "Tasqa" <Tasqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Wed, 07 Sep 2022 10:54:59 +0000
Message-ID: <189975.rc964694517@nixpkgs.nixlore.dev>
In-Reply-To: <189975.rc964126575@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.rc964126575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r964694517
X-GitHub-Login: Tasqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
> @@ -71,5 +85,8 @@ import ./make-test-python.nix ({ pkgs, ... }:
>          client.wait_until_succeeds("kanidm login -D anonymous && kanidm self whoami | grep anonymous@${serverDomain}")
>          rv, result = server.execute("kanidmd recover_account -c ${serverConfigFile} idm_admin 2>&1 | rg -o '[A-Za-z0-9]{48}'")
>          assert rv == 0
> +        client.wait_for_unit("kanidm-unixd.service")
> +        rv, result = client.execute(" kanidm_unixd_status 2>&1 | rg -o 'working!'")

1. :see_no_evil: 
2. It was, only when using the `execute` command
3. & 4 regular grep :ok_hand:
