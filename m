From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduinoOTA: init at 1.4.1
Date: Mon, 05 Jun 2023 10:26:15 +0000
Message-ID: <232055.rc1217865699@nixpkgs.nixlore.dev>
In-Reply-To: <232055.patch.672fe6521a45@nixpkgs.nixlore.dev>
References: <232055@nixpkgs.nixlore.dev> <232055.patch.672fe6521a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232055#discussion_r1217865699
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduinoOTA/default.nix b/pkgs/development/embedded/arduino/arduinoOTA/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "${version}";
> +    hash = "sha256-HaNMkeV/PDEotYp8+rUKFaBxGbZO8qA99Yp2sa6glz8=";
> +  };
> +
> +  vendorHash = null;
> +
> +  postPatch = ''
> +    sed -i 's/\(versionString        = "\)/\1${version}/' version/version.go

In nixpkgs there is the [`substituteInPlace`](https://nixos.org/manual/nixpkgs/stable/#fun-substituteInPlace) utility (for examples grep through nixpkgs) which is preferred over sed.
