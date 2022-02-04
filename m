From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: use resholvePackage
Date: Fri, 04 Feb 2022 08:08:46 +0000
Message-ID: <157641.rc799241392@nixpkgs.nixlore.dev>
In-Reply-To: <157641.patch.f0f6917fd6b5@nixpkgs.nixlore.dev>
References: <157641@nixpkgs.nixlore.dev> <157641.patch.f0f6917fd6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157641#discussion_r799241392
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -77,52 +96,171 @@ stdenv.mkDerivation rec {
> [...]
> -    procps
> -  ] ++ optional stdenv.isDarwin openssl
> -    ++ optional x11Support xclip
> -    ++ optional waylandSupport wl-clipboard
> -    ++ optionals (waylandSupport && dmenuSupport) [ ydotool dmenu-wayland ]
> -    ++ optionals (x11Support && dmenuSupport) [ xdotool dmenu ]
> -  );
> +  solutions = {

My impression is that this is *very* complex. The original file was 168 lines long which seems quite large already for a small tool such as pass. The new version contains 306 lines. I agree many added lines are just comments but these comments increase the impression of complexity: there is no reason to comment something simple in my opinion.

I would prefer an upstream patch grouping all external tool references into functions or variables. Then nixpkgs can *just* patch these lines. The result would be simpler and upstream would be better too.
