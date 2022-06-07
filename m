From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Tue, 07 Jun 2022 10:55:41 +0000
Message-ID: <176565.rc891072698@nixpkgs.nixlore.dev>
In-Reply-To: <176565.rc891071341@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.rc891071341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r891072698
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      rev = "297eab9e5e2c9cc4f41201b68821593a5cf9a725";
> +      sha256 = "1hl2qn7402ia03kjkblj4q4wfypxkil99sivsyk2vrnwwpdp4nzx";
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      install gmqcc $out/bin
> +    '';

BTW, you can specify the correct permissions in install with `install -m755 gmqcc $out/bin`. This will ensure the binary has a 755 permission to it. Not strictly necessary though.
