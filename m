From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: init at 3.9.1
Date: Sun, 09 Aug 2020 19:27:03 +0000
Message-ID: <94828.rc467619677@nixpkgs.nixlore.dev>
In-Reply-To: <94828.patch.01069d25cdcf@nixpkgs.nixlore.dev>
References: <94828@nixpkgs.nixlore.dev> <94828.patch.01069d25cdcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94828#discussion_r467619677
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +
> +    owner = "dopplerhq";
> +    repo = "cli";
> +    rev = version;
> +  };

`rec` makes this a bit more readable
```suggestion
buildGoModule rec {
  pname = "doppler";
  version = "3.9.1";

  src = fetchFromGitHub {
    owner = "dopplerhq";
    repo = "cli";
    rev = version;
    sha256 = "1hfl70k4xz3kxylffybixgklv04sl47knbyd96h8rnmnhscniwzl";
  };
```
