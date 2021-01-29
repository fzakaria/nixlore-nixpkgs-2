From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobgp: init at 2.23.0
Date: Fri, 29 Jan 2021 01:24:02 +0000
Message-ID: <111083.rc566518359@nixpkgs.nixlore.dev>
In-Reply-To: <111083.patch.75e0929ea82e@nixpkgs.nixlore.dev>
References: <111083@nixpkgs.nixlore.dev> <111083.patch.75e0929ea82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111083#discussion_r566518359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gobgp/default.nix b/pkgs/tools/networking/gobgp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postConfigure = ''
> +    export CGO_ENABLED=0
> +  '';
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +    -s -extldflags '-static'

```suggestion
    -s -w -extldflags '-static'
```
