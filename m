From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Wed, 02 Dec 2020 22:24:20 +0000
Message-ID: <105469.rc534522397@nixpkgs.nixlore.dev>
In-Reply-To: <105469.patch.bcc196cae87d@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev> <105469.patch.bcc196cae87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#discussion_r534522397
X-GitHub-Login: flokli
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

why the `s/machine/unnamed/`?
