From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes-rs: init at 1.4.4
Date: Tue, 31 Aug 2021 08:42:30 +0000
Message-ID: <135615.rc699112901@nixpkgs.nixlore.dev>
In-Reply-To: <135615.rc697926011@nixpkgs.nixlore.dev>
References: <135615@nixpkgs.nixlore.dev> <135615.rc697926011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135615#discussion_r699112901
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/pipes-rs/default.nix b/pkgs/misc/screensavers/pipes-rs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lhvy";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "drqoKkju1EkcWGNnliEah37wVhtU2ddJSOZ5MnCNbuo=";
> +  };
> +
> +  cargoLock = { lockFile = ./Cargo.lock; };

The reason behind this action was the different sha256 produced by the local package build compared to the build performed by Ofborg. Thus we I thought it would've been easier to use a cargo.lock file instead. 

Maybe that was not the wisest choice and that the sha256 was different because @VergeDX built it in his MacOS system, I don't know. Do enlighten us if you do know something that we are not aware of! :)
