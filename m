From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.4.1
Date: Thu, 16 Feb 2023 20:53:18 +0000
Message-ID: <216037.rc1109012143@nixpkgs.nixlore.dev>
In-Reply-To: <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
References: <216037@nixpkgs.nixlore.dev> <216037.patch.fc86b2ce077b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216037#discussion_r1109012143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    )
> +    runHook postBuild
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper '${nodejs}/bin/node' "$out/bin/jellyseerr" --add-flags \
> +        "$out/libexec/jellyseerr/deps/jellyseerr/dist/index.js" \
> +        --set NODE_ENV production

```suggestion
    makeWrapper '${nodejs}/bin/node' "$out/bin/jellyseerr" \
      --add-flags "$out/libexec/jellyseerr/deps/jellyseerr/dist/index.js" \
      --set NODE_ENV production
```
