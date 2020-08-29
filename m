From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tegola: 0.11.2 -> 0.12.0
Date: Sat, 29 Aug 2020 04:00:30 +0000
Message-ID: <96442.rc479603857@nixpkgs.nixlore.dev>
In-Reply-To: <96442.patch.e7552a281d2a@nixpkgs.nixlore.dev>
References: <96442@nixpkgs.nixlore.dev> <96442.patch.e7552a281d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96442#discussion_r479603857
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tegola/default.nix b/pkgs/servers/tegola/default.nix
> @@ -2,15 +2,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "go-spatial";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0xrjs0py08q9i31rl0cxi6idncrrgqwcspqks3c5vd9i65yqc6fv";
> +    sha256 = "1bm791cis6bqgvhkk6n03kdxh0y9fdkhsx4rgmv7pm3zzdd7b17r";
>    };

would you mind adding the following:
```
buildFlagsArray = [ "-ldflags=-s -w -X ${goPackagePath}/cmd/tegola/cmd.Version=${version}" ];
```
