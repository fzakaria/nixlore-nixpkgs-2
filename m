From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: init at 1.8.0
Date: Tue, 21 Feb 2023 19:51:39 +0000
Message-ID: <217135.rc1113505899@nixpkgs.nixlore.dev>
In-Reply-To: <217135.patch.9e3db1731f24@nixpkgs.nixlore.dev>
References: <217135@nixpkgs.nixlore.dev> <217135.patch.9e3db1731f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217135#discussion_r1113505899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      hash = "sha256-C0mHKIdvh0PjiP+lTPiBu8M675WywhIgRwBjGKqWOLw=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/localsend/localsend/releases/download/v${version}/LocalSend-${version}.dmg";
> +      hash = "sha256-B6t8T7MSUOD6nTzjEA7TX/IdK5RM+GORVDfrS4HSAQw=";
> +    };
> +  };
> +  src = srcs.${stdenv.hostPlatform.system};

This is missing an or throw unsupported system otherwise it will create a syntax error on other platforms.
