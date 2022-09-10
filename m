From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sat, 10 Sep 2022 21:05:56 +0000
Message-ID: <186697.rc967703179@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945725101@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945725101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r967703179
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  patches = [
> +      ./fix-deno-path.patch
> +  ];
> +
> +  preFixup = ''
> +      wrapProgram $out/bin/quarto --prefix PATH : ${lib.makeBinPath [ deno ]};

I see, but splitting these up is easier to understand and more readable.
