From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Wed, 16 Nov 2022 01:25:14 +0000
Message-ID: <188843.rc1023412017@nixpkgs.nixlore.dev>
In-Reply-To: <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev> <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#discussion_r1023412017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -57,13 +57,40 @@ py.pkgs.buildPythonApplication rec {
> [...]
> +            user = _make_user(SUPERUSER_EMAIL);
> +            user.set_password(SUPERUSER_PASSWORD);
> +            user.is_staff = True;
> +            user.is_superuser = True;
> +            user.save();
> +            print('Superuser created.');
> +        else:
> +            print('Superuser creation skipped. Already exists.');

I would recommend to use ``healthchecks-manage createsuperuser``, so that we do not need to maintain this extra python code.
