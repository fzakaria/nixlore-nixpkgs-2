From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmv: 1.01b -> 2.0
Date: Sun, 02 May 2021 14:42:24 +0000
Message-ID: <116518.rc624705732@nixpkgs.nixlore.dev>
In-Reply-To: <116518.patch.4b907c88918a@nixpkgs.nixlore.dev>
References: <116518@nixpkgs.nixlore.dev> <116518.patch.4b907c88918a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116518#discussion_r624705732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmv/default.nix b/pkgs/tools/misc/mmv/default.nix
> @@ -1,49 +1,30 @@
> [...]
> -  postInstall = ''
> -    for variant in mcp mad mln
> -    do
> -      ln -s mmv "$out/bin/$variant"
> -      ln -s mmv.1 "$out/share/man/man1/$variant.1"
> -    done
> -  '';
> +  nativeBuildInputs = [ gengetopt m4 git gnupg perl autoconf automake help2man pkg-config ];

Heh, what is gnupg even used for?
