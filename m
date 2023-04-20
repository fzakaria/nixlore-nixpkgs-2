From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock-*-module: init at 2.0.{0,1}
Date: Thu, 20 Apr 2023 08:44:24 +0000
Message-ID: <227087.rc1172275274@nixpkgs.nixlore.dev>
In-Reply-To: <227087.patch.7803ac36926e@nixpkgs.nixlore.dev>
References: <227087@nixpkgs.nixlore.dev> <227087.patch.7803ac36926e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227087#discussion_r1172275274
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gtklock/playerctl-module.nix b/pkgs/tools/wayland/gtklock/playerctl-module.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jovanlanik";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-kzGgqFDTeKL6Pfjram7pqVcIm8Avxsvpn1qFrcpd8dw=";
> +  };
> +
> +  nativeBuildInputs = [ gnumake pkg-config ];

`gnumake` being part of `stdenv`, this shouldn't be necessary.

```suggestion
  nativeBuildInputs = [ pkg-config ];
```
