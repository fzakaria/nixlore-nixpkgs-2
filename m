From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 13 Jan 2022 11:06:54 +0000
Message-ID: <152626.rc783856383@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776666387@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776666387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r783856383
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "-Wno-error=pessimizing-move"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
> +  buildInputs = if stdenv.isDarwin then [ libunwind libedit ] else [ ncurses6 ];
> +
> +  postPatch = ''
> +    patchShebangs .

No, let's leave it like this then and go for a quicker, painless merge :)
