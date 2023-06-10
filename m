From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 10 Jun 2023 16:35:28 +0000
Message-ID: <201907.rc1225456597@nixpkgs.nixlore.dev>
In-Reply-To: <201907.rc1225452831@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.rc1225452831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1225456597
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  testScript = ''
> +    import time
> +
> +    machine.wait_for_unit("multi-user.target")
> +
> +    # Let fail2ban start and read its config
> +    time.sleep(5)

Well it waits for the unit to start, but if the configuration is incorrect, the unit still starts correctly but will fail a few moments later
