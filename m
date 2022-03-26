From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cppcheck: 2.7 -> 2.7.3
Date: Sat, 26 Mar 2022 13:38:39 +0000
Message-ID: <165421.rc835766148@nixpkgs.nixlore.dev>
In-Reply-To: <165421.patch.45ab96dd9c1b@nixpkgs.nixlore.dev>
References: <165421@nixpkgs.nixlore.dev> <165421.patch.45ab96dd9c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165421#discussion_r835766148
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cppcheck/default.nix b/pkgs/development/tools/analysis/cppcheck/default.nix
> @@ -1,15 +1,19 @@
> [...]
> +    repo = "cppcheck";
> +    rev = version;
> +    sha256 = "0bwk89nkq67nphplb24daxvg75pv9bgh0kcqr2samhpzmjpvzxm5";
>    };
>  
> -  buildInputs = [ pcre ] ++ lib.optionals withZ3 [ z3 ];
> +  buildInputs = [ pcre
> +    (python3.withPackages (ps: [ps.pygments]))

Not sure if this construction is totally necessary - doesn't just including `python3.pkgs.pygments` achieve the same thing?
