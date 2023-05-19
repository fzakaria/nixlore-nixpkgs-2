From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: add basic tests
Date: Fri, 19 May 2023 16:34:53 +0000
Message-ID: <232159.rc1199159671@nixpkgs.nixlore.dev>
In-Reply-To: <232159.patch.9cdeb84cd97c@nixpkgs.nixlore.dev>
References: <232159@nixpkgs.nixlore.dev> <232159.patch.9cdeb84cd97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232159#discussion_r1199159671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/test-eval-hello-world/default.nix b/pkgs/applications/emulators/craftos-pc/test-eval-hello-world/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  name = "craftos-pc-test-eval-hello-world";
> +  meta.timeout = 60;
> +  buildCommand = ''
> +    export HOME=$(pwd)
> +    mkdir $HOME/.local $HOME/.config
> +    export XDG_CONFIG_DIR=$HOME/.config
> +    export XDG_DATA_DIR=$HOME/.local
> +    ${craftos-pc}/bin/craftos --headless --script ${./init.lua} | grep "Hello Nixpkgs!" > /dev/null

```suggestion
    craftos --headless --script ${./init.lua} | grep "Hello Nixpkgs!" > /dev/null
```
please add to nativeBuildInputs
