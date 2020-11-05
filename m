From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-zsh: Update script, test
Date: Thu, 05 Nov 2020 01:43:44 +0000
Message-ID: <102850.rc517732921@nixpkgs.nixlore.dev>
In-Reply-To: <102850.patch.9813539969d6@nixpkgs.nixlore.dev>
References: <102850@nixpkgs.nixlore.dev> <102850.patch.9813539969d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102850#discussion_r517732921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
> @@ -65,6 +66,42 @@ stdenv.mkDerivation rec {
> [...]
> +          gnused
> +        ]
> +      }
> +
> +      oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion oh-my-zsh" | tr -d '"')"
> +      latestSha="$(curl -L -s https://api.github.com/repos/ohmyzsh/ohmyzsh/commits\?sha\=master\&since\=$oldVersion | jq -r '.[0].sha')"
> +
> +      if [ ! "null" = "$latestSha" ]; then

```suggestion
      if [ "null" != "$latestSha" ]; then
```
