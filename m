From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 03:41:58 +0000
Message-ID: <217402.rc1113795386@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113734448@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113734448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113795386
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +  meta = with lib; {
> +    description = "Active window border replacement for window managers.";
> +    homepage = "https://github.com/deter0/xborder";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ elnudev ];
> +    platforms = platforms.linux;
> +  };

> Is this necessary? 

No. The code will not melt the computer if you don't do this.

On the other hand, there are some arguments against `with` itself as a bad language construction. The main arguments are compiled [here](https://nix.dev/anti-patterns/language#with-attrset-expression).

The text above is too radical for some, but the nested `with` is worth noticing:

https://github.com/NixOS/nix/issues/490

https://github.com/pikajude/nixpkgs/commit/eea78e554e03906524f87406bb3a17d5c5264029

> In my previous packaging PRs this wasn't an issue

Yes. It happens to everyone.

Me included - some old expressions I wrote contain much of it, because, let's be honest, almost everyone copy-pastes those blocks.

> it seems overly verbose without the `with lib;`.

"Excessive verbosity" was never a sufficient reason to start every derivation with

```nix
{ pkgs }: with pkgs;
mkDerivation { . . . }
```

> I think most of the package derivations in nixpkgs I've looked at so far do it this way.

Yes, and it should be changed.
