From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 0.3.0
Date: Tue, 30 May 2023 16:31:16 +0000
Message-ID: <235020.rc1210537022@nixpkgs.nixlore.dev>
In-Reply-To: <235020.patch.f8c233783458@nixpkgs.nixlore.dev>
References: <235020@nixpkgs.nixlore.dev> <235020.patch.f8c233783458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235020#discussion_r1210537022
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sleek/default.nix b/pkgs/development/tools/database/sleek/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postPatch = ''
> +    ln -s --force ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  meta = with lib; {
> +    description = "Sleek is a CLI tool for formatting SQL";

```suggestion
    description = "A CLI tool for formatting SQL";
```

Excerpt from https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

>  Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.
