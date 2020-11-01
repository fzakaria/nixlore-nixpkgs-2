From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable the Systemd remote support
Date: Sun, 01 Nov 2020 13:44:14 +0000
Message-ID: <102244.rc515624062@nixpkgs.nixlore.dev>
In-Reply-To: <102244.patch.53024fb88cf0@nixpkgs.nixlore.dev>
References: <102244@nixpkgs.nixlore.dev> <102244.patch.53024fb88cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102244#discussion_r515624062
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -24,6 +24,10 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>      services.journald.extraConfig = "Storage=volatile";
>      test-support.displayManager.auto.user = "alice";
>  
> +    # To ensure systemd has been compiled with the
> +    # systemd-journal-gatewayd support.
> +    services.journald.enableHttpGateway = true;

Can we test for some service being enabled and running, and not just enable this option?
