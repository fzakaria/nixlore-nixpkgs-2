From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreddit: init at 0.10.1
Date: Sat, 03 Apr 2021 20:24:19 +0000
Message-ID: <113185.rc606706688@nixpkgs.nixlore.dev>
In-Reply-To: <113185.patch.ecae4bfe9de8@nixpkgs.nixlore.dev>
References: <113185@nixpkgs.nixlore.dev> <113185.patch.ecae4bfe9de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113185#discussion_r606706688
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/libreddit/default.nix b/pkgs/servers/libreddit/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "05qs05546b4zz60752xdvvjhihbspifjfs96lvmpw26521n3374h";
> +  };
> +
> +  cargoSha256 = "0gk92bpqp462yrmnlkff311i6rgww4a9pan4xr435q2clajq79lw";
> +
> +  buildInputs = lib.optional stdenv.isDarwin Security;

```suggestion
  buildInputs = lib.optional stdenv.isDarwin Security;
  
  passthru = {
    inherit (nixosTests) libreddit;
  };
```
