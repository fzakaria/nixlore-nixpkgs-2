From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sat, 08 Jul 2023 17:12:55 +0000
Message-ID: <241339.rc1257313253@nixpkgs.nixlore.dev>
In-Reply-To: <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1257313253
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)
> +    yarn --offline build
> +
> +    runHook postBuild
> +    runHook postBuild
> +  '';

```suggestion

    runHook postBuild
  '';
```

Same line twice (error when applying the patch I guess).

Remove one instance of `runHook postBuild` please :)
