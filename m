From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gox: use buildGoModule
Date: Sun, 05 Jun 2022 22:01:59 +0000
Message-ID: <176478.rc889742062@nixpkgs.nixlore.dev>
In-Reply-To: <176478.patch.f42a6bcbf625@nixpkgs.nixlore.dev>
References: <176478@nixpkgs.nixlore.dev> <176478.patch.f42a6bcbf625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176478#discussion_r889742062
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gox/default.nix b/pkgs/development/tools/gox/default.nix
> @@ -1,21 +1,32 @@
> [...]
>      sha256 = "0mkh81hd7kn45dz7b6yhzqsg2mvg1g6pwx89jjigxrnqhyg9vrl7";
>    };
> +  vendorSha256 = null;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/gox --prefix PATH : ${lib.makeBinPath [ go ]}

This does not work :(
