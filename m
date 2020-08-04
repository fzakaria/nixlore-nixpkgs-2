From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: init at 1.0.0
Date: Tue, 04 Aug 2020 18:01:53 +0000
Message-ID: <94625.rc465232072@nixpkgs.nixlore.dev>
In-Reply-To: <94625.patch.616962ffd9de@nixpkgs.nixlore.dev>
References: <94625@nixpkgs.nixlore.dev> <94625.patch.616962ffd9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94625#discussion_r465232072
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bpytop/default.nix b/pkgs/tools/system/bpytop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "aristocratos";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0cxyrk5a9j0ymll9h5b6jq48yjy9srcxh4rmsqk8w0d14prmflgg";
> +  };
> +
> +  phases = [ "unpackPhase" "fixupPhase" "installPhase" ];

Why though? Switching the order of phases is rather harmful IMHO. Also I wouldn't recommend to override `fixupPhase`. IMHO placing the `sed`-expr in `postPatch` and setting `dontBuild = true;` should be enough.
