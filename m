From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Wed, 06 Jan 2021 08:09:03 +0000
Message-ID: <108063.rc552425650@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc552394211@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc552394211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r552425650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir -p "$out/lib/mmdoc"
> +    install "$src/bin/mmdoc" "$out/bin"
> +    install "$src/lib/mmdoc/fuse.basic.min.js" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/highlight.pack.js" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/minimal.css" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/mono-blue.css" "$out/lib/mmdoc"
> +    install "$src/lib/mmdoc/search.js" "$out/lib/mmdoc"
> +    patchShebangs $out/bin

That's because you are overriding `fixupPhase`. See https://github.com/jtojnar/nixpkgs-hammering/blob/e414d83e8fbbc920674ee8ae239395704f3b5d54/explanations/fixup-phase.md
