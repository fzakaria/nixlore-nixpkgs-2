From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Tue, 20 Apr 2021 09:43:53 +0000
Message-ID: <99063.rc616522049@nixpkgs.nixlore.dev>
In-Reply-To: <99063.rc604292245@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.rc604292245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r616522049
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SRombauts";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1c2yyipiqswi5sf9xmpsgw6l1illzmcpkjm56agk6kl2hay23lgr";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

> I'm ambivalent about propagating sqlite, what's typical behaviour for libraries in nixpkgs?

It's not typical, it's just that the one package I tried to build with sqlitecpp needed sqlite as well and it seemed trivial for the reverse dependency to not mention sqlite as a dependency. It shouldn't be that bad if we'd leave it unpropagated.
