From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.4.1
Date: Thu, 16 Feb 2023 19:49:06 +0000
Message-ID: <216037.rc1108952094@nixpkgs.nixlore.dev>
In-Reply-To: <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
References: <216037@nixpkgs.nixlore.dev> <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216037#discussion_r1108952094
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    shopt -s dotglob
> +    pushd deps/jellyseerr
> +    rm -r config/*
> +    yarn build
> +    popd

```suggestion
    (
      shopt -s dotglob
      cd deps/jellyseerr
      rm -r config/*
      yarn build
    )
```
this localizes effects of shopt and cd to a subshell and doesn't change the environment the rest of the build script configured.
