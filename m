From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] treewide: some desktop file cleanups
Date: Tue, 22 Feb 2022 17:35:37 +0000
Message-ID: <161374.rc812196212@nixpkgs.nixlore.dev>
In-Reply-To: <161374.rc812189818@nixpkgs.nixlore.dev>
References: <161374@nixpkgs.nixlore.dev> <161374.rc812189818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161374#discussion_r812196212
X-GitHub-Login: K900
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

Thanks, I do like this more. Applied.
