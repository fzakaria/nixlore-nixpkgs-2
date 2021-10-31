From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 22:46:21 +0000
Message-ID: <144037.rc739887044@nixpkgs.nixlore.dev>
In-Reply-To: <144037.r793768273@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.r793768273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739887044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    chmod +x -- ${esc pname}
> +  '';
> +
> +  installPhase = ''
> +    set -eu || exit
> +    mkdir -p -- "$out"/bin
> +    cp -- build/${esc pname} "$out"/bin/${esc unwrappedName}
> +    cp -- ${esc pname} "$out"/bin

```suggestion
    mkdir -p "$out/bin"
    cp build/MarbleMarcher "$out"/bin/${unwrappedName}
    cp MarbleMarcher "$out/bin"
```
