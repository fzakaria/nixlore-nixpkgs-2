From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Sat, 06 Mar 2021 18:45:50 +0000
Message-ID: <106857.rc588916316@nixpkgs.nixlore.dev>
In-Reply-To: <106857.rc588914618@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev> <106857.rc588914618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#discussion_r588916316
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -248,13 +272,18 @@ let
>  
>        # Working directory will be /tmp
>        script = ''
> -        set -euo pipefail
> +        set -euxo pipefail

How so? I added it because debugging people's issues without the shell commands in the logs is quite difficult. Also so much functionality of cert renewal happens in bash. Personally I've found it quite useful.
