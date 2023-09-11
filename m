From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: move to by-name hierarchy
Date: Mon, 11 Sep 2023 22:31:35 +0000
Message-ID: <254284.rc1322133566@nixpkgs.nixlore.dev>
In-Reply-To: <254284.rc1322101322@nixpkgs.nixlore.dev>
References: <254284@nixpkgs.nixlore.dev> <254284.rc1322101322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254284#discussion_r1322133566
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
> @@ -3,20 +3,20 @@
> [...]
> -, libobjc
>  , libtool
>  , ncurses
>  , pkg-config
>  , readline
>  , wget
> -, wxGTK
> +, wxGTK32

Overrides can also be used to just make minor changes to packages, e.g.

```nix
.override (old: {
  wxGTK = old.wxGTK.overrideAttrs ...;
})
```

Similarly the `darwin` change could also cause breakage, consider:
```nix
.override {
  libobjc = ...;
}
```

These overrides would now silently not do anything anymore.

Of course, Nixpkgs has always not really enforced not having such breakages, but the migration to `pkgs/by-name` should not cause more of these to happen. This is a problem to be fixed in the future.

I opened https://github.com/NixOS/nixpkgs/pull/254632 to have this written down.
