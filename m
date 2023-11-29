From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:27:31 +0000
Message-ID: <232915.rc1409986502@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409986502
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,62 @@
> [...]
> +      environment.PORT = toString cfg.port;
> +      serviceConfig = {
> +        Type = "exec";
> +        StateDirectory = "overseerr";
> +        WorkingDirectory = "${pkgs.overseerr}/libexec/overseerr/deps/overseerr";
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.overseerr}/bin/overseerr";
> +        BindPaths = [ "/var/lib/overseerr/:${pkgs.overseerr}/libexec/overseerr/deps/overseerr/config/" ];

Not a blocker, but I see the package is being referred to a lot in this setup. Consider adding a `package` option to make it easier for users to override the contents of these directories.
