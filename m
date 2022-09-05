From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Mon, 05 Sep 2022 14:26:37 +0000
Message-ID: <188265.rc962961201@nixpkgs.nixlore.dev>
In-Reply-To: <188265.rc956000925@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.rc956000925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r962961201
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7063,6 +7063,8 @@ with pkgs;
>  
>    hockeypuck-web = callPackage ../servers/hockeypuck/web.nix { };
>  
> +  holochain-launcher-bin = callPackage ../applications/misc/holochain-launcher-bin { };

> The launcher at least is build on rust and javascript which is unlikely to break.

it's built on tauri, which does rely on rust and javascript but has its own build process. my initial attempt of packaging it revealed unsolvable issues in tauri's toolchain which i did report upstream and are probably solved by now (haven't tested it yet).

> Also nixpkgs already has a very fast speed for updates so I don't think that update speed is a real world concern.

just to clarify my concern is not about the auto-update involving the bot, but rather repairing breaking changes in upstream packaging.

however, your final points resonate with me enough that i'm willing to consider the binary package as a stop-gap:


> The main problems I see:
> 
>     * end users do not know which package to choose
>     * more maintenance
>     * having both packages uses more resources than only having one.
