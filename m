From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuijam: init at unstable 2020-06-05
Date: Wed, 24 Jun 2020 19:36:03 +0000
Message-ID: <90622.rc445125405@nixpkgs.nixlore.dev>
In-Reply-To: <90622.patch.1d01ed145a0f@nixpkgs.nixlore.dev>
References: <90622@nixpkgs.nixlore.dev> <90622.patch.1d01ed145a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90622#discussion_r445125405
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tuijam/default.nix b/pkgs/applications/audio/tuijam/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cfangmeier";
> +    repo = pname;
> +    rev = "7baec6f6e80ee90da0d0363b430dd7d5695ff03b";
> +    sha256 = "1l0s88jvj99jkxnczw5nfj78m8vihh29g815n4mg9jblad23mgx5";
> +  };
> +
> +  buildInputs = [ python3Packages.Babel ];

this should be `propagatedBuildInputs`, and likely babel wont exist for the application outside of build.
