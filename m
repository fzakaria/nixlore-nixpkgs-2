From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Tue, 10 May 2022 22:14:51 +0000
Message-ID: <172395.rc869719872@nixpkgs.nixlore.dev>
In-Reply-To: <172395.patch.34ca5d865163@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.patch.34ca5d865163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r869719872
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/autoconf-cache/default.nix b/pkgs/build-support/autoconf-cache/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, gettext, autoconf, automake }:
> +
> +stdenv.mkDerivation {
> +  name = "autoconf-cache";
> +  src = ./src;
> +
> +  buildInputs = [ gettext autoconf automake ];

```suggestion
  nativeBuildInputs = [ gettext autoconf automake ];
```

programs that are run during the build should be in nativeBuildInputs
