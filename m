From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sat, 17 Dec 2022 18:32:10 +0000
Message-ID: <205636.rc1051440232@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1045327953@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1045327953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051440232
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/services/webhook.nix b/nixos/tests/services/webhook.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "webhook";
> +
> +  nodes = {
> +    webhookMachine = { pkgs, ... }: {
> +      services.webhook = {
> +        enable = true;
> +      };
> +    };

Oh, what I was trying to say was to put another node in the `nodes` attribute; two VMs talking to each other.
That's how most networked tests are written.
I don't really know how port forwarding compares to having two VMs in a network.
