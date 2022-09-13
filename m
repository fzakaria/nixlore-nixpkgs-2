From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semgrep: 0.108.0 -> 0.112.1
Date: Tue, 13 Sep 2022 08:05:45 +0000
Message-ID: <190999.rc969285114@nixpkgs.nixlore.dev>
In-Reply-To: <190999.patch.e25cd2f13c97@nixpkgs.nixlore.dev>
References: <190999@nixpkgs.nixlore.dev> <190999.patch.e25cd2f13c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190999#discussion_r969285114
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -21,9 +21,10 @@ buildPythonApplication rec {
> [...]
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "typing-extensions~=4.2" "typing-extensions" \
> +      --replace "attrs~=21.3" "attrs" \
> +      --replace "boltons~=21.0" "boltons" \
>        --replace "jsonschema~=3.2" "jsonschema" \
> -      --replace "boltons~=21.0" "boltons"
> +      --replace "typing-extensions~=4.2" "typing-extensions" \

Would you mind migrating this to `pythonRelaxDepsHook`?
