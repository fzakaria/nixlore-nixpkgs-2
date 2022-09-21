From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpcmd: Init package
Date: Wed, 21 Sep 2022 17:53:55 +0000
Message-ID: <160847.rc976830628@nixpkgs.nixlore.dev>
In-Reply-To: <160847.patch.08394f5666ff@nixpkgs.nixlore.dev>
References: <160847@nixpkgs.nixlore.dev> <160847.patch.08394f5666ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160847#discussion_r976830628
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dpcmd/default.nix b/pkgs/tools/misc/dpcmd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/DediProgSW/SF100Linux";
> +    description = "Linux software for SF100/SF600";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ felixsinger ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```

Is there something about the software that fundamentally cannot work on other unices?  I know upstream put "Linux" in the name of the package, but there are no Linux-specific `#include`s...

Overly-restrictive `meta.platforms` settings are really annoying to people who don't use `x86_64-linux`.  Nixpkgs shouldn't `throw` simply because nobody's tried a particular platform/package combination yet...
