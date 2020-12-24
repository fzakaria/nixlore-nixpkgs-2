From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: init at 1.2.0
Date: Thu, 24 Dec 2020 08:41:10 +0000
Message-ID: <107506.rc548449849@nixpkgs.nixlore.dev>
In-Reply-To: <107506.patch.047e73534dbd@nixpkgs.nixlore.dev>
References: <107506@nixpkgs.nixlore.dev> <107506.patch.047e73534dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107506#discussion_r548449849
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pe-parse/default.nix b/pkgs/development/libraries/pe-parse/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "trailofbits";
> +    repo = "pe-parse";
> +    rev = "v${version}";
> +    sha256 = "1jvfjaiwddczjlx4xdhpbgwvvpycab7ix35lwp3wfy44hs6qpjqv";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +

Could be a candidate for multiple outputs if you wish to reduce dependers' closure size
```nix
  outputs = [ "out" "dev" "bin" ];

  postInstall = ''
    moveToOutput bin $bin
  '';
```
