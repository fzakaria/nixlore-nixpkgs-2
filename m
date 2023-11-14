From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cljfmt: init at 0.11.2
Date: Tue, 14 Nov 2023 18:36:12 +0000
Message-ID: <245783.rc1393070294@nixpkgs.nixlore.dev>
In-Reply-To: <245783.r1730459954@nixpkgs.nixlore.dev>
References: <245783@nixpkgs.nixlore.dev> <245783.r1730459954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245783#discussion_r1393070294
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cljfmt/default.nix b/pkgs/development/tools/cljfmt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-H:Log=registerResource:"
> +    "--initialize-at-build-time"
> +    "--diagnostics-mode"
> +    "--report-unsupported-elements-at-runtime"
> +    "--no-fallback"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

Would not hurt to add a simple [package test](https://nixos.org/manual/nixpkgs/stable/#sec-package-tests)?

```nix
  passthru.tests.version = testers.testVersion { package = cljfmt; };
```
