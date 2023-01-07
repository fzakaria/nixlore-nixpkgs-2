From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 20:09:53 +0000
Message-ID: <209192.rc1064042111@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064042111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    # sysconfdir is $(prefix)/etc by default and it breaks the configuration file loading feature
> +    # changing sysconfdir to /etc breaks the build in this part of the makefile because it tries
> +    # to write to /etc inside the sandbox
> +    # this patch redirects it to write to $out/etc instead of /etc
> +    ./fix-makefiles.patch
> +  ];
> +
> +  # preConfigurePhases = [ "preConfigure" ];

```suggestion
```
