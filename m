From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] holochain-launcher: init at 0.6.0
Date: Sat, 03 Sep 2022 19:25:59 +0000
Message-ID: <188265.rc962194054@nixpkgs.nixlore.dev>
In-Reply-To: <188265.rc956000925@nixpkgs.nixlore.dev>
References: <188265@nixpkgs.nixlore.dev> <188265.rc956000925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188265#discussion_r962194054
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

an example that i'm aware of is firefox vs firefox-bin.

the release binaries of the holochain-launcher currently ship with multiple vendored binaries of holochain and also a lair-keystore binary. building this default bundle from source has significant resource implications. OTOH, the source build can be configurable and users could choose to opt-out of (some of the) default holochain binaries.

i also think that the source build will be more prone to breaking and thus it can be beneficial to have the binary package as well in cases someone favors most recent versions over the advantages of the source build.
