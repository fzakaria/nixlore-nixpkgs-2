From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Wed, 02 Dec 2020 23:05:48 +0000
Message-ID: <105469.rc534542288@nixpkgs.nixlore.dev>
In-Reply-To: <105469.rc534522988@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev> <105469.rc534522988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#discussion_r534542288
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
> @@ -51,29 +51,33 @@ in makeTest {
> [...]
>    };
>    testScript = ''
> -    machine.wait_for_unit("cloud-init.service")
> -    machine.succeed("cat /tmp/cloudinit-write-file | grep -q 'cloudinit'")
> +    unnamed.wait_for_unit("cloud-init.service")
> +
> +    # To wait until cloud-init terminates its run
> +    unnamed.wait_until_succeeds("ls /run/cloud-init/result.json")

If you want, you can take a look at `nixos/modules/services/system/cloud-init.nix`, and how we invoke with various parameters in different units, then see where the `write_files` modules is handled inside cloud-init.

It's probably easier to just wait on `cloud-config.target`, which should include all of them (I think)?
