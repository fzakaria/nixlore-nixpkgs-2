From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 18 Feb 2022 22:47:06 +0000
Message-ID: <160782.rc810385248@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810385248
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    cp -a $src/src/ui $out/share/src
> +
> +    mv $out/bin/rustdesk{,-unwrapped}
> +    install -Dm0777 /dev/stdin $out/bin/rustdesk << EOF
> +    #!/usr/bin/env bash
> +    cd $out/share
> +    exec $out/bin/rustdesk-unwrapped "\$@"
> +    EOF

I think we should use `wrapProgram` instead, something like this should work:
```suggestion
    wrapProgram $out/bin/rustdesk --run "cd $out/share"
```
With `wrapProgram` added to `nativeBuildInputs` of course :)

This would change a bit if my comment below is applied, you'd have to use `makeWrapper` instead of `wrapProgram`
