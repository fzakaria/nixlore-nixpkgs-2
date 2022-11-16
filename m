From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Wed, 16 Nov 2022 01:23:08 +0000
Message-ID: <188843.rc1023411041@nixpkgs.nixlore.dev>
In-Reply-To: <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev> <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#discussion_r1023411041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -57,13 +57,40 @@ py.pkgs.buildPythonApplication rec {
> [...]
>              SECRET_KEY = file.readline()
> +    EMAIL_HOST_PASSWORD_FILE = os.getenv("EMAIL_HOST_PASSWORD_FILE")
> +    if EMAIL_HOST_PASSWORD_FILE:
> +        with open(EMAIL_HOST_PASSWORD_FILE, "r") as file:
> +            EMAIL_HOST_PASSWORD = file.readline()
> +  '';
> +
> +  # Thanks to linuxserver.io for this code block: https://github.com/linuxserver/docker-healthchecks/blob/master/root/etc/cont-init.d/30-config#L116

The link is no longer working

```suggestion
  # Thanks to linuxserver.io for this code block: https://github.com/linuxserver/docker-healthchecks/blob/master/root/etc/s6-overlay/s6-rc.d/init-healthchecks-config/run#L115-L133
```

but since we are not directly copying the code and it is even in another language I would rather drop this entirely.
