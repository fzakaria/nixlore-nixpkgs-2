From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: fix mosquitto configuration
Date: Fri, 09 Apr 2021 14:41:35 +0000
Message-ID: <118896.rc610682954@nixpkgs.nixlore.dev>
In-Reply-To: <118896.patch.75047877e34a@nixpkgs.nixlore.dev>
References: <118896@nixpkgs.nixlore.dev> <118896.patch.75047877e34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118896#discussion_r610682954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant.nix b/nixos/tests/home-assistant.nix
> @@ -14,9 +14,10 @@ in {
>      environment.systemPackages = with pkgs; [ mosquitto ];
>      services.mosquitto = {
>        enable = true;
> +      checkPasswords = true;

This is required so the nixos module includes the password file, that is rendered anyway. :facepalm:
