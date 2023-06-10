From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Sat, 10 Jun 2023 17:03:28 +0000
Message-ID: <201907.rc1225468367@nixpkgs.nixlore.dev>
In-Reply-To: <201907.rc1225452831@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev> <201907.rc1225452831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#discussion_r1225468367
X-GitHub-Login: RaitoBezarius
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

ffs, now I really want this to be patched but let's put it aside
The problem is that your test is going to be flakey with probability 1 on Hydra :(
