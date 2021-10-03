From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: fix --app-name for compatibility with NSM
Date: Sun, 03 Oct 2021 21:26:34 +0000
Message-ID: <140129.rc720909715@nixpkgs.nixlore.dev>
In-Reply-To: <140129.patch.a89400db621a@nixpkgs.nixlore.dev>
References: <140129@nixpkgs.nixlore.dev> <140129.patch.a89400db621a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140129#discussion_r720909715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -44,6 +44,16 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  patchPhase = ''
> +    # --with-appname="$0" is evaluated with $0=.carla-wrapped instead of carla. Fix that.
> +    for file in $(grep -rl -- '--with-appname="$0"' | grep -v "test.sh")
> +    do

```suggestion
    for file in $(grep -rl -- '--with-appname="$0"' | grep -v "test.sh"); do
```
