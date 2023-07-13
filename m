From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Thu, 13 Jul 2023 19:01:08 +0000
Message-ID: <243271.rc1262951151@nixpkgs.nixlore.dev>
In-Reply-To: <243271.rc1262785109@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev> <243271.rc1262785109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#discussion_r1262951151
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -35,24 +32,64 @@ in
> [...]
> +            settings = {
> +              main = {
> +                capslock = "overload(control, esc)";
> +              };
> +            };
> +          };
> +          external_keyboard = {
> +            ids = [ "1ea7:0907" ];

No, it will have an effect in general, but not if you have `["*"]` id in both `default` and another file. Therefore `default.conf` has higher priority.
In this example, `externalKeyboard` is correct because it does not have an `*` identifier, but a concrete one.
Is this what you mean?
