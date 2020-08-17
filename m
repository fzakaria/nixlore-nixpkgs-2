From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Mon, 17 Aug 2020 22:23:01 +0000
Message-ID: <95446.rc471807250@nixpkgs.nixlore.dev>
In-Reply-To: <95446.patch.fa30c9abed61@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.patch.fa30c9abed61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r471807250
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -115,8 +115,21 @@ rec {
> [...]
> +          in
> +            if filteredSet == {}
> +              then throw ''
> +                ${baseMsg}
> +
> +                However it seems as there are no options defined in ${showOption prefix}. Are you sure you've
> +                declared your options properly? This happens if you e.g. declared your options in `types.submodule'
> +                under `config' rather than `options'.

From looking at this, I just noticed that in #82743 I introduced a mistake in the error message for missing options! I created https://github.com/NixOS/nixpkgs/pull/95718 to fix it again, which will unfortunately give a merge conflict again. Alternatively you could incorporate the commit from that PR into this one.

With that changed, I suggest to change the error message to
```suggestion
                However there are no options defined in ${showOption prefix}. Are you sure you've
                declared your options properly? This can happen if you declared your options in `types.submodule'
                under `config' rather than `options'.
```

(note that this should be `prefix` and not `firstDef.prefix` from my PR)
