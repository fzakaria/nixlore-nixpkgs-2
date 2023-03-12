From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Sun, 12 Mar 2023 22:32:45 +0000
Message-ID: <217707.rc1133334129@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.710d6dfa873a@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.710d6dfa873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1133334129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/install-setup-hook.sh b/pkgs/os-specific/bsd/openbsd/install-setup-hook.sh
> @@ -0,0 +1,8 @@
> +addNetBSDInstallMakeFlags() {
> +  export INSTALL_FILE="install -U -c"
> +  export INSTALL_DIR="install -U -d"
> +  export INSTALL_LINK="install -U -l h"
> +  export INSTALL_SYMLINK="install -U -l s"
> +}
> +
> +preConfigureHooks+=(addNetBSDInstallMakeFlags)

```suggestion
addOpenBSDInstallMakeFlags() {
  export INSTALL_FILE="install -U -c"
  export INSTALL_DIR="install -U -d"
  export INSTALL_LINK="install -U -l h"
  export INSTALL_SYMLINK="install -U -l s"
}

preConfigureHooks+=(addOpenBSDInstallMakeFlags)
```
