From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Wed, 02 Dec 2020 22:25:29 +0000
Message-ID: <105469.rc534522988@nixpkgs.nixlore.dev>
In-Reply-To: <105469.patch.bcc196cae87d@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev> <105469.patch.bcc196cae87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#discussion_r534522988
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

This is a bit hacky. I'd really prefer if we could wait for the the service that's supposed to be creating this. Is this part of `cloud-init.service` (On which we already wait in L54), or what other unit handles the `write_files` part?

Maybe we just need to wait on another one of the services? `cloud-final.service` maybe, or just the entire `cloud-config.target`?
