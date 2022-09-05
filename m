From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Mon, 05 Sep 2022 13:53:23 +0000
Message-ID: <188265.rc962931802@nixpkgs.nixlore.dev>
In-Reply-To: <188265.rc956000925@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.rc956000925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r962931802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7063,6 +7063,8 @@ with pkgs;
>  
>    hockeypuck-web = callPackage ../servers/hockeypuck/web.nix { };
>  
> +  holochain-launcher-bin = callPackage ../applications/misc/holochain-launcher-bin { };

> building this default bundle from source has significant resource implications.

but we would build them in separate packages? Then they are cached by hydra and for an end user it makes no difference. 

> i also think that the source build will be more prone to breaking and thus it can be beneficial to have the binary package as well in cases someone favors most recent versions over the advantages of the source build.

The launcher at least is build on rust and javascript which is unlikely to break. Also nixpkgs already has a very fast speed for updates so I don't think that update speed is a real world concern.

The main problems I see:
- end users do not know which package to choose
- more maintenance
- having both packages uses more resources than only having one.
