From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: 20200127 -> 20200711
Date: Wed, 05 Aug 2020 22:37:53 +0000
Message-ID: <93678.rc466042453@nixpkgs.nixlore.dev>
In-Reply-To: <93678.patch.922596a99b87@nixpkgs.nixlore.dev>
References: <93678@nixpkgs.nixlore.dev> <93678.patch.922596a99b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93678#discussion_r466042453
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
> @@ -1,53 +1,48 @@
> [...]
> +# invoked and complains about it being an unknown toolset. We could use `makeWrapper`, but
> +# then we’d need to still craft a script that does the `php libexec/arcanist/bin/...` dance
> +# anyway... So just do everything at once.
> +let makeWrapper = toolset: ''
> +    cat << WRAPPER > $out/bin/${toolset}
> +    #!$shell -e
> +    export PATH='${php}/bin/'\''${PATH:+':'}\$PATH
> +    ${php}/bin/php $out/libexec/arcanist/bin/${toolset} "\$@"

Nit: `exec`
