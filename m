From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 19:54:32 +0000
Message-ID: <121777.rc632065500@nixpkgs.nixlore.dev>
In-Reply-To: <121777.patch.94e89ada9d05@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev> <121777.patch.94e89ada9d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#discussion_r632065500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dendrite.nix b/nixos/tests/dendrite.nix
> @@ -0,0 +1,102 @@
> [...]
> +    name = "dendrite";
> +    meta = with pkgs.lib; {
> +      maintainers = teams.matrix.members;
> +    };
> +
> +    nodes = {
> +      homeserver = { pkgs, ... }: {
> +        specialisation.running.configuration = {

This is the culprit as it will build the configuration `running` but not run it. With
```suggestion
```
it should work.
The option `specialisation` can be used for switching configuration within a test.
