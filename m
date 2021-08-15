From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 15 Aug 2021 22:29:08 +0000
Message-ID: <133984.rc689152035@nixpkgs.nixlore.dev>
In-Reply-To: <133984.rc689005161@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.rc689005161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r689152035
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/update.sh b/pkgs/applications/version-management/sourcehut/update.sh
> @@ -36,19 +38,33 @@ update_version() {
> [...]
> 
> +  # Update vendorSha256 of Go modules
> +  nixFile="${1%srht}".nix
> +  nixFile="${nixFile/build/builds}"
> +  retry=true
> +  while "$retry"; do
> +    retry=false;
> +    exec < <(exec nix -L build -f "$root" sourcehut.python.pkgs."$1" 2>&1)

@SuperSandro2000, could you elaborate please? What is failing? And does it have to be fixed?
