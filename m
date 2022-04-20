From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metal-cli: 0.7.3 -> 0.7.4
Date: Wed, 20 Apr 2022 16:03:55 +0000
Message-ID: <169087.rc854312233@nixpkgs.nixlore.dev>
In-Reply-To: <169087.rc854179868@nixpkgs.nixlore.dev>
References: <169087@nixpkgs.nixlore.dev> <169087.rc854179868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169087#discussion_r854312233
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -2,22 +2,29 @@
> [...]
> +  subPackages = [ "cmd/metal" ];
> +
>    ldflags = [
>      "-X github.com/equinix/metal-cli/cmd.Version=${version}"
>    ];
>  
> -  vendorSha256 = "sha256-F8d5i9jvjY11Pv6w0ZXI3jr0Wix++B/w9oRTuJGpQfE=";
> +  # Tests aren't worth running (Few & irrelevant)

> Is it few/irrelevant because of subPackages?
> 
> If it's few/irrelevant either way then please keep `doCheck = false;`

Also, to mimic upstream build: https://github.com/equinix/metal-cli/blob/main/Makefile#L53

The tests part is collateral effect, since in the test itself it tries to build the binaries (https://github.com/equinix/metal-cli/blob/main/tests/main_test.go#L31) and the plus the tests is not in the go expected path (alongside its code).
