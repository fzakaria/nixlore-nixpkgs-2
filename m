From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metal-cli: 0.7.3 -> 0.7.4
Date: Sun, 17 Apr 2022 21:45:37 +0000
Message-ID: <169087.rc851807350@nixpkgs.nixlore.dev>
In-Reply-To: <169087.patch.e148dfe8b866@nixpkgs.nixlore.dev>
References: <169087@nixpkgs.nixlore.dev> <169087.patch.e148dfe8b866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169087#discussion_r851807350
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -2,21 +2,24 @@
> [...]
>    ];
>  
> -  vendorSha256 = "sha256-F8d5i9jvjY11Pv6w0ZXI3jr0Wix++B/w9oRTuJGpQfE=";
> -
> +  # FIX-ME: Tests exist but aren't running.
> +  #   go build github.com/equinix/metal-cli/tests: no non-test Go files in /build/source/tests
> +  #   could not build binary for metal: exit status 1FAIL     github.com/equinix/metal-cli/tests
>    doCheck = false;

You can remove this, and use `subPackages = [ "cmd/metal" ];`.
