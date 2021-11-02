From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: devendor some packages
Date: Tue, 02 Nov 2021 19:22:02 +0000
Message-ID: <142700.rc741397407@nixpkgs.nixlore.dev>
In-Reply-To: <142700.rc735123575@nixpkgs.nixlore.dev>
References: <142700@nixpkgs.nixlore.dev> <142700.rc735123575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142700#discussion_r741397407
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,28 +1,48 @@
> [...]
> -    rev = "3f13e1cc2419fac837952c44d7be9db78b054a2f";
> -    sha256 = "1bbg8cwrgncmcavqpj3yp4dbfkip1i491krp6dcpgvsd5yfr7f0v";
> +  src = fetchFromGitHub {
> +    owner = "citra-emu";
> +    repo = "citra";
> +    rev = "a5d01c0c1543be2a51aa9f9e8d9d06f67ff92c0d";
> +    sha256 = "8inLjJBuqvJnJQguHTJh/VBRm/IzF0j62g0zcoDYOTQ=";
> +    fetchSubmodules = true;

preferably citra would find them using pkg-config and the deps could be put in buildInputs but that would require patching

please create an upstream issue asking for the possibility to use system deps
