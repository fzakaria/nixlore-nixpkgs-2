From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: mark as broken
Date: Thu, 16 Mar 2023 14:51:58 +0000
Message-ID: <221320.rc1138815825@nixpkgs.nixlore.dev>
In-Reply-To: <221320.rc1137812643@nixpkgs.nixlore.dev>
References: <221320@nixpkgs.nixlore.dev> <221320.rc1137812643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221320#discussion_r1138815825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
> @@ -30,6 +30,13 @@ rustPlatform.buildRustPackage rec {
>      nix
>    ];
>  
> +  # not compatible with current nix version:
> +  # $ harmonia
> +  # The program must call nix::initNix() before calling any libstore library functions.
> +  # [1]    148943 IOT instruction (core dumped)  ./result/bin/harmonia
> +  # See https://github.com/nix-community/harmonia/ for a maintained fork

I set up a vote on what we should do here: https://github.com/NixOS/nixpkgs/issues/221498
