From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cagebreak: Fix the test
Date: Mon, 17 May 2021 16:46:24 +0000
Message-ID: <123381.rc633694192@nixpkgs.nixlore.dev>
In-Reply-To: <123381.patch.f691e6c074da@nixpkgs.nixlore.dev>
References: <123381@nixpkgs.nixlore.dev> <123381.patch.f691e6c074da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123381#discussion_r633694192
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -17,56 +17,27 @@ in
>    let
>      alice = config.users.users.alice;
>    in {
> +    # Automatically login on tty1 as a normal user:
>      imports = [ ./common/user-account.nix ];
> +    services.getty.autologinUser = "alice";
> +    programs.bash.loginShellInit = ''
> +      if [ "$(tty)" = "/dev/tty1" ]; then

Is this necessary at all in the test VM?
