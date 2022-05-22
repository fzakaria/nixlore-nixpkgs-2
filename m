From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Sun, 22 May 2022 00:09:07 +0000
Message-ID: <173108.rc878774188@nixpkgs.nixlore.dev>
In-Reply-To: <173108.rc873160554@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev> <173108.rc873160554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#discussion_r878774188
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
> @@ -0,0 +1,69 @@
> [...]
> +    start_all()
> +    phone.wait_for_unit("phosh.service")
> +
> +    with subtest("Check that we can see the lock screen info page"):
> +        # Saturday, January 1
> +        phone.succeed("timedatectl set-time '2022-01-01 07:00'")
> +
> +        phone.wait_for_text("Saturday")

`timedatectl set-time` sets the local time (UTC in the VM), and the timezone of the test VM doesn't depend on that of the host machine.
