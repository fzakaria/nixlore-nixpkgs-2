From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyoxisizer: init at 0.10.3
Date: Tue, 29 Dec 2020 09:23:59 +0000
Message-ID: <107175.rc549632072@nixpkgs.nixlore.dev>
In-Reply-To: <107175.patch.be9e01e7e01f@nixpkgs.nixlore.dev>
References: <107175@nixpkgs.nixlore.dev> <107175.patch.be9e01e7e01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107175#discussion_r549632072
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyoxidizer/default.nix b/pkgs/development/tools/pyoxidizer/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "07hd00nyg1mbjlg8241ci5w6clqchcrlmld2vy4nca26j5b4k46k";
> +  };
> +
> +  cargoSha256 = "14k81n56w29fdwm1bwbsmb3p7nawjbvfrqg2p74a0bz33hq5iby3";
> +  depsBuildBuild = [ openssl pkgconfig python38 ];
> +  doCheck = false;

The whole `meta` section is missing i.e.
```
  meta = with stdenv.lib; {
    description = "A utility for producing binaries that embed Python";
    homepage = "https://github.com/indygreg/PyOxidizer";
    license = licenses.mpl20;
    maintainers = with maintainers; [ matthiasbeyer ];
    platforms = ???
  };
```
[manual](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes) for further information on the meta attribute.
