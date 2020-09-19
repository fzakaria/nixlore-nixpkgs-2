From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Add submissions option for postfix and test
Date: Sat, 19 Sep 2020 18:53:42 +0000
Message-ID: <91691.rc491482731@nixpkgs.nixlore.dev>
In-Reply-To: <91691.patch.a2885216ef6a@nixpkgs.nixlore.dev>
References: <91691@nixpkgs.nixlore.dev> <91691.patch.a2885216ef6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91691#discussion_r491482731
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postfix-raise-smtpd-tls-security-level.nix b/nixos/tests/postfix-raise-smtpd-tls-security-level.nix
> @@ -0,0 +1,44 @@
> [...]
> +        with open("/etc/postfix/master.cf") as masterCf:
> +          for line in masterCf:
> +            if state == 1 and line.startswith("submissions"):
> +              state = 2
> +            elif state == 2 and line.startswith(" ") and "smtpd_tls_security_level=encrypt" in line:
> +              success = True
> +            elif state == 2 and not line.startswith(" "):
> +              state == 3

@typetetris Typo: `state == 3` instead of `state = 3`?
