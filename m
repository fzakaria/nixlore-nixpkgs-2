From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprshade: init v0.9.3
Date: Sun, 03 Sep 2023 04:16:20 +0000
Message-ID: <252822.rc1314095474@nixpkgs.nixlore.dev>
In-Reply-To: <252822.patch.cb3762e61b42@nixpkgs.nixlore.dev>
References: <252822@nixpkgs.nixlore.dev> <252822.patch.cb3762e61b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252822#discussion_r1314095474
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "loqusion";
> +    repo = "hyprshade";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-ou072V9nZUqf5DEolkMQy979SjaZs4iOuoszw50k4Y8=";
> +  };
> +
> +  propagatedBuildInputs = [ pdm pdm-backend more-itertools click ];

```suggestion
  nativeBuildInputs = [
    pdm-backend
  ];

  propagatedBuildInputs = [ more-itertools click ];
```
`pdm-backend` is a build time only dependency.
