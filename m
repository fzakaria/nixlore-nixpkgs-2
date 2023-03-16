From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: mark as broken
Date: Thu, 16 Mar 2023 14:48:13 +0000
Message-ID: <221320.rc1138808825@nixpkgs.nixlore.dev>
In-Reply-To: <221320.rc1137812643@nixpkgs.nixlore.dev>
References: <221320@nixpkgs.nixlore.dev> <221320.rc1137812643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221320#discussion_r1138808825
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

I had asked the people behind the project already what to do with. Response was like that:

> I don't know 100% how to deal with this. Because actually i want to keep supporting harmonia but i'm really busy right now. i'm sorry we haven't upstreamed harmonia into the nixpkgs either, the package in our repo is still building. just against nix2.11 iirc

So they are still using the project but they do not see maintaining a nixpkgs package as their priority. I didn't wanted to steal their name from them either.
