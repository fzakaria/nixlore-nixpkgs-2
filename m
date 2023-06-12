From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Mon, 12 Jun 2023 08:36:01 +0000
Message-ID: <201907.rc1226292151@nixpkgs.nixlore.dev>
In-Reply-To: <201907.rc1225452831@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.rc1225452831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1226292151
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

Soooo, it seems I don't know how to read and there is an option `--test` to check the config
