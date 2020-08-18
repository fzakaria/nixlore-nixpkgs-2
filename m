From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: improve error-message for undeclared options if prefix contains no options
Date: Tue, 18 Aug 2020 10:39:07 +0000
Message-ID: <95446.rc472082866@nixpkgs.nixlore.dev>
In-Reply-To: <95446.rc471807250@nixpkgs.nixlore.dev>
References: <95446@nixpkgs.nixlore.dev> <95446.rc471807250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95446#discussion_r472082866
X-GitHub-Login: Ma27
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

Ah nice :-)
Rebased and updated accordingly.
