From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 14:55:36 +0000
Message-ID: <153497.rc780315887@nixpkgs.nixlore.dev>
In-Reply-To: <153497.rc780277087@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev> <153497.rc780277087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#discussion_r780315887
X-GitHub-Login: romildo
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

The packaged content is not ELF binaries, and `jdupes` already takes care of linking. This was inspired by https://github.com/NixOS/nixpkgs/pull/121534#commits-pushed-6f55db1

In this package, `patchShebangs` is needed to fix a build script, and not a installed one, and because of that it has to be explicit in the nix expression. Shebangs are fixed automatically in the `fixupPhase` for installed files only, as far as I know.
