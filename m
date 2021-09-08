From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 08 Sep 2021 00:16:57 +0000
Message-ID: <136998.rc703933961@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r703933961
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # Some easy metadata, in case I forget.
> +  meta = {
> +    homepage = "http://jdownloader.org/";
> +    description = "Free, open-source download management tool";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ lib.maintainers.remgodow ];
> +  };

```suggestion
  meta = with lib; {
    homepage = "http://jdownloader.org/";
    description = "Free, open-source download management tool";
    license = licenses.gpl3;
    platforms = platforms.unix;
    maintainers = with maintainers; [ remgodow ];
  };
```

Will be nice to add yourself to `maintainers/maintainer-list.nix` in a separate commit, otherwise the CI will fail as it is not able to find the attribute `remgodow`.

BTW If you have any ideas whether this is using `gpl3Only` or `gpl3Plus`?
