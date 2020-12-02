From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Wed, 02 Dec 2020 23:24:31 +0000
Message-ID: <105469.rc534550870@nixpkgs.nixlore.dev>
In-Reply-To: <105469.rc534522397@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev> <105469.rc534522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#discussion_r534550870
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
> @@ -51,29 +51,33 @@ in makeTest {
>      networking.hostName = "";
>    };
>    testScript = ''
> -    machine.wait_for_unit("cloud-init.service")
> -    machine.succeed("cat /tmp/cloudinit-write-file | grep -q 'cloudinit'")
> +    unnamed.wait_for_unit("cloud-init.service")

It's probably because the hostname is unset now, and now the closure, instead of having a hostname after its name in the attribute set, now has a hostname equal to an empty string. NixOS handles this by tagging it as "unnamed".
