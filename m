From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools: disable -pie when -r or -Ur are used
Date: Wed, 07 Jul 2021 00:49:10 +0000
Message-ID: <128674.rc664963209@nixpkgs.nixlore.dev>
In-Reply-To: <128674.patch.a1c875fa3fd8@nixpkgs.nixlore.dev>
References: <128674@nixpkgs.nixlore.dev> <128674.patch.a1c875fa3fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128674#discussion_r664963209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
> @@ -37,7 +37,7 @@ fi
>  for flag in "${!hardeningEnableMap[@]}"; do
>    case $flag in
>      pie)
> -      if [[ ! ("$*" =~ " -shared " || "$*" =~ " -static ") ]]; then
> +      if [[ ! ("$*" =~ " -shared " || "$*" =~ " -static " || "$*" =~ " -r " || "$*" =~ " -Ur ") ]]; then

maybe a case is better to read? On the other hand it is already very nested.
