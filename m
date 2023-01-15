From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Sun, 15 Jan 2023 11:09:21 +0000
Message-ID: <210812.rc1070563484@nixpkgs.nixlore.dev>
In-Reply-To: <210812.rc1070555867@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev> <210812.rc1070555867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#discussion_r1070563484
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -654,6 +653,55 @@ in {
> [...]
> +          keyFile = "/luks.key";
> +        };
> +    '';
> +    enableOCR = true;
> +    preBootCommands = ''
> +      machine.start()
> +      machine.wait_for_text("Enter passphrase for")
> +      machine.send_chars("supersecret\n")

I don't think it's necessary: if the passphrase is not accepted grub drops you in the emergency shell and the test should timeout. Unless... you want the test to fail fast, but it will probably never fail, not here.
