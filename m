From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Tue, 06 Sep 2022 20:12:12 +0000
Message-ID: <189975.rc964126575@nixpkgs.nixlore.dev>
In-Reply-To: <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev> <189975.patch.fb3f7d70b438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#discussion_r964126575
X-GitHub-Login: Flakebi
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

1. There’s an extra leading space in the string
2. The `2>&1` is unnecessary?
3. I see that the `-o` flag is used above as well, but I don’t understand why, it should work without
4. Last but not least, I think grep is installed by default, so a simple ` | grep 'working!'` as in line 83 should work as well :)
