From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Tue, 27 Apr 2021 11:47:14 +0000
Message-ID: <119540.rc621130919@nixpkgs.nixlore.dev>
In-Reply-To: <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.patch.fa827f3f6246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r621130919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -214,6 +214,47 @@ nixBuild() {
> [...]
> +                local j="$1"; shift 1
> +                local k="$1"; shift 1
> +                evalArgs+=("$i" "$j" "$k")
> +                ;;
> +              *)
> +                buildArgs+=("$i")
> +                ;;
> +            esac

```suggestion
            case "$1" in
              --recreate-lock-file|--no-update-lock-file|--no-write-lock-file|--no-registries|--commit-lock-file)
                evalArgs+=("$1")
                ;;
              --update-input)
                evalArgs+=("$1" "$2")
                shift 1
                ;;
              --override-input)
                evalArgs+=("$1" "$2" "$3")
                shift 2
                ;;
              *)
                buildArgs+=("$1")
                ;;
            esac
            shift 1
```
