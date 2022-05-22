From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Sun, 22 May 2022 00:25:36 +0000
Message-ID: <173108.rc878775220@nixpkgs.nixlore.dev>
In-Reply-To: <173108.rc873160667@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev> <173108.rc873160667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#discussion_r878775220
X-GitHub-Login: zhaofengli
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

Sure thing. I'm not entirely sure what the cause of the jankiness is, but I suspect it has something to do with the animations.
