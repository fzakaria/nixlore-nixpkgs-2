From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeycomb-refinery: init at 1.19.0
Date: Thu, 10 Nov 2022 23:45:19 +0000
Message-ID: <200424.rc1019708746@nixpkgs.nixlore.dev>
In-Reply-To: <200424.patch.bb6bd4411000@nixpkgs.nixlore.dev>
References: <200424@nixpkgs.nixlore.dev> <200424.patch.bb6bd4411000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200424#discussion_r1019708746
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/honeycomb/refinery/default.nix b/pkgs/servers/tracing/honeycomb/refinery/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # We could in principle implement that, but it's significant work to little
> +    # payoff.
> +    ./0001-add-NO_REDIS_TEST-env-var-that-disables-Redis-requir.patch
> +  ];
> +
> +  excludedPackages = [ "cmd/test_redimem" ];
> +
> +  ldflags = [ "-X main.BuildID=${version}" ];

Ref: #177698
```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X main.BuildID=${version}"
  ];
```
