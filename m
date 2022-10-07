From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Fri, 07 Oct 2022 17:46:05 +0000
Message-ID: <194457.rc990359551@nixpkgs.nixlore.dev>
In-Reply-To: <194457.rc988340243@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev> <194457.rc988340243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#discussion_r990359551
X-GitHub-Login: SuperSandro2000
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

This is the default for cmake and I think meson.
