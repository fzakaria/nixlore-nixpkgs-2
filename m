From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: add
Date: Wed, 10 Jun 2020 21:21:05 +0000
Message-ID: <89206.rc438415104@nixpkgs.nixlore.dev>
In-Reply-To: <89206.patch.d2460f7028ce@nixpkgs.nixlore.dev>
References: <89206@nixpkgs.nixlore.dev> <89206.patch.d2460f7028ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89206#discussion_r438415104
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_p11/default.nix b/pkgs/os-specific/linux/pam_p11/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenSC";
> +    repo = "pam_p11";
> +    rev = "pam_p11-${version}";
> +    sha256 = "1caidy18rq5zk82d51x8vwidmkhwmanf3qm25x1yrdlbhxv6m7lk";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
