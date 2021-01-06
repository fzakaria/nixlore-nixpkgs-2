From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbogit: init at v1.2.0
Date: Wed, 06 Jan 2021 20:26:05 +0000
Message-ID: <108599.rc552945010@nixpkgs.nixlore.dev>
In-Reply-To: <108599.patch.c6ff52406fb0@nixpkgs.nixlore.dev>
References: <108599@nixpkgs.nixlore.dev> <108599.patch.c6ff52406fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108599#discussion_r552945010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turbogit/default.nix b/pkgs/development/tools/turbogit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  vendorSha256 = "sha256-6fxbxpROYiNw5SYdQAIdy5NfqzOcFfAlJ+vTQyFtink=";
> +
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    # Move turbogit binary to tug
> +    mv $out/bin/turbogit $out/bin/tug

```suggestion
    ln -s $out/bin/turbogit $out/bin/tug
```
It would be better to keep both executables.
