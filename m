From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmpreaper: init at 1.6.17
Date: Mon, 27 Mar 2023 22:31:02 +0000
Message-ID: <223440.rc1149849267@nixpkgs.nixlore.dev>
In-Reply-To: <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
References: <223440@nixpkgs.nixlore.dev> <223440.patch.0980b86854dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223440#discussion_r1149849267
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  meta = {
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
> +    homepage = "https://packages.debian.org/sid/tmpreaper";
> +    description = "Clean up files in directories based on their age";
> +    license = "GPL-2.0-only";
> +  };
> +
> +  buildInputs = [ autoconf automake ];

this should be `nativeBuildInputs` to not break cross-compiles, and ideally use `autoreconfHook` if that works too. should also be moved before `meta`, which is usually the last attribute in a derivation.
