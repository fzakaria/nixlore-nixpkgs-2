From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] treewide: some desktop file cleanups
Date: Tue, 22 Feb 2022 17:29:23 +0000
Message-ID: <161374.rc812189818@nixpkgs.nixlore.dev>
In-Reply-To: <161374.patch.c169a9c40d49@nixpkgs.nixlore.dev>
References: <161374@nixpkgs.nixlore.dev> <161374.patch.c169a9c40d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161374#discussion_r812189818
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-desktopitem/default.nix b/pkgs/build-support/make-desktopitem/default.nix
> @@ -1,67 +1,96 @@
> [...]
> +
> +  renderLine = name: value: if value != null then "${name}=${value}" else null;
> +
> +  renderSection = sectionName: attrs:
> +    let
> +      lines = builtins.filter (v: v != null) (lib.mapAttrsToList renderLine attrs);
> +    in
> +      builtins.concatStringsSep "\n" ([ "[${sectionName}]" ] ++ lines);

IMO use of `pipe` here would be easier to understand:
```suggestion
    lib.pipe attrs [
      (lib.mapAttrsToList renderLine)
      (builtins.filter (v: !isNull v))
      (builtins.concatStringsSep "\n")
      (section: ''
        [${sectionName}]
        ${section}
      '')
    ];
```
