From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Thu, 14 Mar 2024 19:04:27 +0000
Message-ID: <129388.rc1525367615@nixpkgs.nixlore.dev>
In-Reply-To: <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r1525367615
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    "-DLVI_MITIGATION_BINDIR=/build/source/lvi_mitigation_bin"
> +  ];
> +
> +  # required, otherwise we fail on -nostdinc++
> +  NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
> +
> +  meta = with lib; {
> +    description = "A hardware-agnostic open source library for developing applications that utilize Hardware-based Trusted Execution Environments";

The description seems a little long. I would remove the term “Hardware-based” because it’s redundant (I think that all trusted execution environments are hardware-based by definition. I don’t really know anything TEEs though, so correct me if I’m wrong). If you decide to keep the term “Hardware-based”, then you should make the H lowercase.
