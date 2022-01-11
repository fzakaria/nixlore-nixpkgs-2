From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qodem: init at 1.0.1
Date: Tue, 11 Jan 2022 13:29:13 +0000
Message-ID: <154553.rc782142952@nixpkgs.nixlore.dev>
In-Reply-To: <154553.patch.7a981b212678@nixpkgs.nixlore.dev>
References: <154553@nixpkgs.nixlore.dev> <154553.patch.7a981b212678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154553#discussion_r782142952
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qodem/default.nix b/pkgs/tools/networking/qodem/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "klamonte";
> +    repo = "qodem";
> +    rev = "v${version}";
> +    sha256 = "NAdcTVmNrDa3rbsbxJxFoI7sz5NK5Uw+TbP+a1CdB+Q=";
> +  };
> +
> +  buildInputs = [ autoconf automake ncurses SDL gpm miniupnpc ];

autoconf and automake should be `nativeBuildInputs`, because when cross-compiling you need the versions for the system doing the build.  You can make sure you've got everything in the right build inputs array by setting `strictDeps = true`.
