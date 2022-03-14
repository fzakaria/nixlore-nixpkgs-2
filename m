From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Mon, 14 Mar 2022 07:09:18 +0000
Message-ID: <162745.rc825642765@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc825523220@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc825523220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r825642765
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owee/default.nix b/pkgs/development/ocaml-modules/owee/default.nix
> @@ -1,15 +1,16 @@
> [...]
> -    owner = "let-def";
> -    repo = "owee";
> -    rev = "v${version}";
> -    sha256 = "0jp8ca57488d7sj2nqy4yxcdpda6sxx51yyi8k6888hbinhyqp0j";
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/let-def/owee/releases/download/v0.4/owee-0.4.tbz";

@vbgl did this change in another PR so I dropped it form here
