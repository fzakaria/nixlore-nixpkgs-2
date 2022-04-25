From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Shells autoenable
Date: Mon, 25 Apr 2022 20:10:05 +0000
Message-ID: <142737.rc857989087@nixpkgs.nixlore.dev>
In-Reply-To: <142737.patch.3b0f110c5d22@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev> <142737.patch.3b0f110c5d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737#discussion_r857989087
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -54,6 +54,11 @@ rec {
>      else
>        shell;
>  
> +  # Check if the shellName appears as pname of a shell set in users.users of the given config
> +  usedAsShell = shellName: config:
> +    any (s: shellName == (s.pname or null))

I think a better option would be to check `s.shellPath`. This is less likely to pick up something by accident, but not as strict as checking for equality on the derivation, i.e. overriding the shell package would still work.
