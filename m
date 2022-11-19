From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Sat, 19 Nov 2022 17:18:27 +0000
Message-ID: <173108.rc1027118108@nixpkgs.nixlore.dev>
In-Reply-To: <173108.rc873160667@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev> <173108.rc873160667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#discussion_r1027118108
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
> @@ -0,0 +1,69 @@
> [...]
> +        # Saturday, January 1
> +        phone.succeed("timedatectl set-time '2022-01-01 07:00'")
> +
> +        phone.wait_for_text("Saturday")
> +        phone.screenshot("01lockinfo")
> +
> +    with subtest("Check that we can unlock the screen"):
> +        phone.send_chars("${pin}", delay=0.2)

Seems to me like it defaults to 0.01s by default
