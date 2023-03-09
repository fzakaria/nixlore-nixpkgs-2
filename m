From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 09:32:21 +0000
Message-ID: <216245.rc1130715968@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130715968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        bzip2 -dc ${v} > ${libDir}/dlib-data/${n}
> +      '') data.data)}
> +
> +      mkdir -p $out/bin
> +      ln -s ${libDir}/cli.py $out/bin/howdy
> +
> +      mkdir -p "$out/share/bash-completion/completions"
> +      installShellCompletion --bash howdy/src/autocomplete/howdy

Ugh, this really should be done by build system. I wonder why they do not have one.
