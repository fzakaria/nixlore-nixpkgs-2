From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Wed, 05 Oct 2022 21:21:51 +0000
Message-ID: <194457.rc988365143@nixpkgs.nixlore.dev>
In-Reply-To: <194457.rc988340243@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.rc988340243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r988365143
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/guestfs-tools/default.nix b/pkgs/tools/virtualization/guestfs-tools/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/virt-win-reg \
> +      --prefix PERL5LIB : ${with perlPackages; makeFullPerlPath [ hivex libintl-perl libguestfs ]}
> +  '';
> +
> +  enableParallelBuilding = true;
> +

They tried to enable this by default a few years ago, and it basically broke so many packages that they decided to just disable it again.
