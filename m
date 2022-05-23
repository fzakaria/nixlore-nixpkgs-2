From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprocs: init at 0.2.2
Date: Mon, 23 May 2022 13:34:35 +0000
Message-ID: <174096.rc879464223@nixpkgs.nixlore.dev>
In-Reply-To: <174096.patch.22e0c737ad48@nixpkgs.nixlore.dev>
References: <174096@nixpkgs.nixlore.dev> <174096.patch.22e0c737ad48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174096#discussion_r879464223
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mprocs/default.nix b/pkgs/tools/misc/mprocs/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mprocs";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "pvolok";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

I don't think `refs/tags` is needed
```suggestion
    rev = "v${version}";
```
