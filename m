From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 15:01:54 +0000
Message-ID: <153497.rc780320154@nixpkgs.nixlore.dev>
In-Reply-To: <153497.rc780277087@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev> <153497.rc780277087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#discussion_r780320154
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/graphite/default.nix b/pkgs/data/themes/graphite/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  # These fixup steps are slow and unnecessary.
> +  dontPatchELF = true;
> +  dontRewriteSymlinks = true;

I am still not sure if those optimizations are really worth. Would be better to either fix this at the `stdenv` level (so all packages could have the same optimizations) or at least some documentation about this, otherwise the gains are very minimal.
