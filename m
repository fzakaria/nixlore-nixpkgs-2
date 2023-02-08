From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 08 Feb 2023 19:57:22 +0000
Message-ID: <175000.rc1100613989@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100613989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out
> +    cp -R bin config lib modules plugins $out
> +
> +    substituteInPlace $out/bin/opensearch \
> +      --replace 'bin/opensearch-keystore' "$out/bin/opensearch-keystore"
> +
> +    wrapProgram $out/bin/opensearch \
> +      --prefix PATH : "${lib.makeBinPath [ util-linux gnugrep coreutils ]}" \

We don't really need to wrap gnugrep and coreutils since they are always there on nixos.
