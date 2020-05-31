From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem: init at 2020-03-26
Date: Sun, 31 May 2020 18:51:21 +0000
Message-ID: <89192.rc432973626@nixpkgs.nixlore.dev>
In-Reply-To: <89192.rc432972941@nixpkgs.nixlore.dev>
References: <89192@nixpkgs.nixlore.dev> <89192.rc432972941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89192#discussion_r432973626
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      sha256 = "0gkzxv80rgg8lgp9av5qp6xng3ldhnbjz9d6r7ym784fw8yx41yj";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +    puredata

'puredata' is the application that 'gem' is a plugin for. ./configure requires puredata to be available when building, but after building there doesn't appear to be anything in the gem package linking directly to puredata, which is why I figured it could be in `nativeBuildInputs`. Not sure though?
