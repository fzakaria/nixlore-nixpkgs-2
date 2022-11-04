From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Fri, 04 Nov 2022 08:08:53 +0000
Message-ID: <188843.rc1013723024@nixpkgs.nixlore.dev>
In-Reply-To: <188843.rc958169848@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev> <188843.rc958169848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#discussion_r1013723024
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -57,13 +57,40 @@ py.pkgs.buildPythonApplication rec {
> [...]
> +    import os
> +    SUPERUSER_EMAIL = os.getenv("SUPERUSER_EMAIL")
> +    SUPERUSER_PASSWORD_FILE = os.getenv("SUPERUSER_PASSWORD_FILE")
> +    if SUPERUSER_PASSWORD_FILE:
> +        with open(SUPERUSER_PASSWORD_FILE, "r") as file:
> +            SUPERUSER_PASSWORD = file.readline()
> +    if SUPERUSER_EMAIL and SUPERUSER_PASSWORD:
> +        if User.objects.filter(email=SUPERUSER_EMAIL).count()==0:

Done 👍🏻
