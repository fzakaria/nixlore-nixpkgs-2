From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-obc: init at 1.3.0
Date: Tue, 12 Jul 2022 13:01:57 +0000
Message-ID: <180711.rc918941884@nixpkgs.nixlore.dev>
In-Reply-To: <180711.patch.09e68b853589@nixpkgs.nixlore.dev>
References: <180711@nixpkgs.nixlore.dev> <180711.patch.09e68b853589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180711#discussion_r918941884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/fzf-obc/default.nix b/pkgs/shells/bash/fzf-obc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/${pname}/{bin,lib/${pname},plugins/{kill,gradle}}
> +    install -m644 bin/* $out/opt/${pname}/bin
> +    install -m644 lib/${pname}/* $out/opt/${pname}/lib/${pname}
> +    install -m644 plugins/kill/* $out/opt/${pname}/plugins/kill
> +    install -m644 plugins/gradle/* $out/opt/${pname}/plugins/gradle

```suggestion
    mkdir -p $out/opt/fzf-obc/{bin,lib/fzf-obc,plugins/{kill,gradle}}
    install -m644 bin/* $out/opt/fzf-obc/bin
    install -m644 lib/fzf-obc/* $out/opt/fzf-obc/lib/fzf-obc
    install -m644 plugins/kill/* $out/opt/fzf-obc/plugins/kill
    install -m644 plugins/gradle/* $out/opt/fzf-obc/plugins/gradle
```

Why are we copying this into opt?
