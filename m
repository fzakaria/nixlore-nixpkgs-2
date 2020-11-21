From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sat, 21 Nov 2020 22:48:09 +0000
Message-ID: <104530.rc528252417@nixpkgs.nixlore.dev>
In-Reply-To: <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528252417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dns-over-https/default.nix b/pkgs/tools/networking/dns-over-https/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  goDeps = ./deps.nix;
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/m13253/dns-over-https";
> +    description = "High performance DNS over HTTPS client & server";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ dwoffinden ];
> +    license = licenses.mit;
> +  };

```suggestion
  pname = "dns-over-https";
  version = "2.2.2";

  src = fetchFromGitHub {
    owner = "m13253";
    repo = pname;
    rev = "v${version}";
    sha256 = "12xklf7k07vlqbd7xv9p4c6385h874k8g5sagpcg891lib174bad";
  };
  
  goPackagePath = "github.com/m13253/dns-over-https";

  vendorSha256 = "07jnrhrn45diw7mgscsiwagsdqbh0p69dnwx5bi10v2jrc66zkjd";

  subPackages = [ "doh-client" "doh-server" ];

  meta = with stdenv.lib; {
    homepage = "https://github.com/m13253/dns-over-https";
    description = "High performance DNS over HTTPS client & server";
    platforms = platforms.unix;
    maintainers = with maintainers; [ dwoffinden ];
    license = licenses.mit;
  };
```

Go module does not use deps.nix. Please remove that.
