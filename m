From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Sun, 03 Jul 2022 13:57:15 +0000
Message-ID: <179893.rc912491338@nixpkgs.nixlore.dev>
In-Reply-To: <179893.patch.9104b29c39ce@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev> <179893.patch.9104b29c39ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#discussion_r912491338
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/radioboat/default.nix b/pkgs/applications/audio/radioboat/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "radioboat";
> +    rev = "v${version}";
> +    sha256 = "sha256-Qsv5jeyvlsQNGz1/kizLKI9Q5WnNGcacx/iOrArqbZ8=";
> +  };
> +
> +  vendorSha256 = "sha256-fttql4Z8mzhrYyoGmIwCDJSf4iMKHG7mtXObhjH5p2Q=";
> +
> +  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];

```suggestion
  ldflags = [ "-s" "-w" ];
```
This flag doesn't do anything. I think you need to patch [this](https://github.com/slashformotion/radioboat/blob/10e8d1e5d80034487666d8d9d7d0f97e53ee0872/cmd/root.go#L24) out to properly specify a version.
