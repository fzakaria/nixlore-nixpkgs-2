From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Tue, 18 Oct 2022 12:41:02 +0000
Message-ID: <186112.rc998155536@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc986140447@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc986140447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r998155536
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +let
> +  columnar = fetchFromGitHub {
> +    owner = "manticoresoftware";
> +    repo = "columnar";
> +    rev = "b211815f";
> +    sha256 = "sha256-7oWqa1P1sGUkaTuMLWz36KhR42SjEWQo/4g+JKAsJOU=";
> +  };
> +  galera_branch = "5e7af6e5";

I've got an alternate version that uses mkDerivation to build all the subprojects rather than having manticore's build process unpack & build them itself - would that be preferred? https://github.com/jdelStrother/nixpkgs/commit/29f27f742b09cf4e54b75184ccba86fe83e2392b
