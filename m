From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: Add version check to setup script
Date: Fri, 01 Jan 2021 06:34:36 +0000
Message-ID: <108102.rc550737850@nixpkgs.nixlore.dev>
In-Reply-To: <108102.patch.8fa084dc0f0d@nixpkgs.nixlore.dev>
References: <108102@nixpkgs.nixlore.dev> <108102.patch.8fa084dc0f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108102#discussion_r550737850
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1,6 +1,12 @@
>  set -eu
>  set -o pipefail
>  
> +if [ -n "${BASH_VERSINFO-}" ] && [ "${BASH_VERSINFO-}" -lt 4 ]; then
> +    echo "Detected older Bash than is supported by Nixpkgs."
> +    echo "You must install a newer version of Bash to continue."

how much newer? How about 
```
Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})
Please install Bash 4 or greater to continue.
```
