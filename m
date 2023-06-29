From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_27: 1.27.1+k3s1 -> 1.27.2+k3s1
Date: Thu, 29 Jun 2023 12:46:05 +0000
Message-ID: <239204.rc1246572672@nixpkgs.nixlore.dev>
In-Reply-To: <239204.patch.dce6feaf7711@nixpkgs.nixlore.dev>
References: <239204@nixpkgs.nixlore.dev> <239204.patch.dce6feaf7711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239204#discussion_r1246572672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
> @@ -3,19 +3,24 @@
>  
>  set -x -eu -o pipefail
>  
> +MINOR_VERSION="${1:?Must provide a minor version number, like '26', as the only argument}"
> +
>  WORKDIR=$(mktemp -d)
> -trap "rm -rf ${WORKDIR}" EXIT
> +# trap "rm -rf ${WORKDIR}" EXIT

```suggestion
trap "rm -rf ${WORKDIR}" EXIT
```
