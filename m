From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: init at 1.0.2
Date: Mon, 26 Dec 2022 03:40:22 +0000
Message-ID: <206720.rc1057047663@nixpkgs.nixlore.dev>
In-Reply-To: <206720.rc1057036105@nixpkgs.nixlore.dev>
References: <206720@nixpkgs.nixlore.dev> <206720.rc1057036105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206720#discussion_r1057047663
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  # Tests require network connectivity to query https://api.osv.dev.
> +  doCheck = false;
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = osv-scanner;
> +  };

The purpose is testing that the binary executes and is built with the correct version. `$package --version` is already the default command.
