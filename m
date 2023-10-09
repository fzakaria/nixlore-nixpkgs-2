From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nccm: init at 1.3.0
Date: Mon, 09 Oct 2023 06:30:36 +0000
Message-ID: <256344.rc1349899072@nixpkgs.nixlore.dev>
In-Reply-To: <256344.patch.4ccf3067062c@nixpkgs.nixlore.dev>
References: <256344@nixpkgs.nixlore.dev> <256344.patch.4ccf3067062c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256344#discussion_r1349899072
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nccm/package.nix b/pkgs/by-name/nc/nccm/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp nccm/nccm $out/bin
> +
> +    mkdir -p $out/share/nccm
> +    cp nccm/nccm.yml $out/share/nccm

But the share directory should not be used like this. This issue should probably be addressed upstream.
