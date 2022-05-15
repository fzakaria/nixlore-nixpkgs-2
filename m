From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Sun, 15 May 2022 12:17:48 +0000
Message-ID: <173108.rc873160667@nixpkgs.nixlore.dev>
In-Reply-To: <173108.patch.25cb2fd76058@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev> <173108.patch.25cb2fd76058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#discussion_r873160667
X-GitHub-Login: tomfitzhenry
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

Consider leaving a comment to explain why a longer delay is needed.
