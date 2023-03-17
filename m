From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Fri, 17 Mar 2023 20:30:22 +0000
Message-ID: <221540.rc1140678696@nixpkgs.nixlore.dev>
In-Reply-To: <221540.patch.20d0901eae17@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev> <221540.patch.20d0901eae17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#discussion_r1140678696
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
> @@ -0,0 +1,31 @@
> [...]
> +
> +DEST="$(mktemp -d)"
> +echo "drv files will be written to $DEST" 1>&2
> +IMPORT="$1"
> +shift
> +ATTR="$1"
> +shift
> +ARGS="$1"

```suggestion
if [ "$#" -neq 3 ]; then
    cat <<-EOF 
    This script expects three arguments:
    1. A nix expression to instantiate (e.g. `<nixpkgs/nixos/release-small.nix>`)
    2. The name of the Hydra jobset attr within (1) (e.g. `tested`)
    3. Additional args to `nix-instantiate` (e.g. `system = ["aarch64-linux"]'`
    
    Example usage:
    $ make -j32 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-small.nix>' tested 'supportedSystems = ["x86_64-linux"];')
    EOF
    exit 1
fi
DEST="$(mktemp -d)"
echo "drv files will be written to $DEST" 1>&2
IMPORT="$1"
ATTR="$2"
ARGS="$3"

readonly DEST IMPORT ATTR ARGS
```
