From: "patwid" <patwid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiprompt-gtk-py: init at unstable-2022-06-17
Date: Sat, 17 Feb 2024 10:13:50 +0000
Message-ID: <179022.rc1493293477@nixpkgs.nixlore.dev>
In-Reply-To: <179022.patch.98f138bd0a84@nixpkgs.nixlore.dev>
References: <179022@nixpkgs.nixlore.dev> <179022.patch.98f138bd0a84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179022#discussion_r1493293477
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hiprompt-gtk-py/default.nix b/pkgs/tools/security/hiprompt-gtk-py/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    gtk3
> +    gtk-layer-shell
> +    (python3.withPackages (pp: with pp; [
> +      pygobject3
> +    ]))
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    mainProgram = "hiprompt-gtk";
```

so that we can use `lib.getExe` in https://github.com/nix-community/home-manager/pull/4655
