From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:48:41 +0000
Message-ID: <165484.rc836392183@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836361325@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836361325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836392183
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "devito";
> +    owner = "devitocodes";
> +    rev = "bbad3b17be8c9061ca1967760827b2e4b1f11afe";
> +    sha256 = "1yd89jh897fkc7089smgnxmgkvwkd0bsap1i93ixmh7pwzjsbdm3";
> +  };
> +
> +  # several tests fail but they pass outside the build (I've tested it); they are also very slow.

Hm, most of them are MPI related, which I assume don't work because of network issues. Also troubleshooting them is extremely stressful bcs it takes hours to complete them all (this is a HPC library after all).
I can run it and put the log in a pastebin either way, I sincerly wish we could fix the testing phase so that I could offload that to hydra.
