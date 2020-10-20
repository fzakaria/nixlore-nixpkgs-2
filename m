From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases.nix: always include attr name in error msg
Date: Tue, 20 Oct 2020 20:58:13 +0000
Message-ID: <101210.rc508834947@nixpkgs.nixlore.dev>
In-Reply-To: <101210.patch.c7d6957c45ff@nixpkgs.nixlore.dev>
References: <101210@nixpkgs.nixlore.dev> <101210.patch.c7d6957c45ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101210#discussion_r508834947
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -5,110 +5,134 @@ with self;
> [...]
> -                     aliases;
> -in
> +    lib.mapAttrs (n: alias:
> +      # Check if the alias' value is a string from `removedReason`; this helps
> +      # avoid confusing errors:
> +      #     https://github.com/NixOS/nixpkgs/pull/101098
> +      if lib.isString alias then
> +        throw "Attribute ${n} in <nixpkgs> has been removed; ${alias}"

`<nixpkgs>` might not always exist (e.g. in a flakes-based system). Maybe just `s/<nixpkgs>/Nixpkgs/`?
