From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 13:35:40 +0000
Message-ID: <158513.rc2443316869@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc2443316510@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc2443316510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443316869
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/pwquality-conf-format.nix b/nixos/modules/security/pwquality/pwquality-conf-format.nix
> @@ -0,0 +1,274 @@
> [...]
> +  type = types.submodule {
> +    freeformType =
> +      with types;
> +      (attrsOf (
> +        nullOr (oneOf [
> +          str
> +          int
> +          bool

Alternatively, you could allow it, but then make sure to document this aspect of the format in the option where it's used.
