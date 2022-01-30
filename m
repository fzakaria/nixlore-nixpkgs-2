From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeema: init at 1.7.0
Date: Sun, 30 Jan 2022 17:31:56 +0000
Message-ID: <157362.rc795218332@nixpkgs.nixlore.dev>
In-Reply-To: <157362.rc795176107@nixpkgs.nixlore.dev>
References: <157362@nixpkgs.nixlore.dev> <157362.rc795176107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157362#discussion_r795218332
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/skeema/default.nix b/pkgs/tools/system/skeema/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "skeema";
> +    repo = "skeema";
> +    rev = "v${version}";
> +    sha256 = "1a75vixrpidim641809nj931r73zvbj2rsls7d80z7w87maav51m";
> +  };
> +
> +  vendorSha256 = null;
> +  doCheck = false;

Indeed, I didn't know it was not easy to skip tests with Go.

You could use `checkFlags = [ "-short" ];` anyway: it will skip a subset of the currently failing tests :)
