From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: Add version check to setup script
Date: Wed, 23 Jun 2021 11:09:16 +0000
Message-ID: <108102.rc656991843@nixpkgs.nixlore.dev>
In-Reply-To: <108102.patch.8fa084dc0f0d@nixpkgs.nixlore.dev>
References: <108102@nixpkgs.nixlore.dev> <108102.patch.8fa084dc0f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108102#discussion_r656991843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1,6 +1,12 @@
>  set -eu
>  set -o pipefail
>  
> +if [ -n "${BASH_VERSINFO-}" ] && [ "${BASH_VERSINFO-}" -lt 4 ]; then

```suggestion
if [[ ${BASH_VERSINFO:0} -lt 4 ]]; then
```
