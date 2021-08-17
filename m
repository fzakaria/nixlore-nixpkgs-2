From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Tue, 17 Aug 2021 20:45:04 +0000
Message-ID: <134349.rc690709501@nixpkgs.nixlore.dev>
In-Reply-To: <134349.patch.beb286364694@nixpkgs.nixlore.dev>
References: <134349@nixpkgs.nixlore.dev> <134349.patch.beb286364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349#discussion_r690709501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,31 +1,53 @@
> [...]
> +      ++ lib.optional withPulse "pulse"
> +      ++ lib.optional stdenv.hostPlatform.isLinux "alsa"
> +      ++ lib.optional stdenv.hostPlatform.isDarwin "coreaudio"
> +      ++ [ "dummy" ]
> +    )}"
> +  ]
> +  ++ lib.optional (stdenv.hostPlatform ? mpg123)
>      "--with-cpu=${stdenv.hostPlatform.mpg123.cpu}";

```suggestion
  ] ++ lib.optional (stdenv.hostPlatform ? mpg123) "--with-cpu=${stdenv.hostPlatform.mpg123.cpu}";
```
