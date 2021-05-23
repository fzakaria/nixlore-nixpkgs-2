From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 19:09:35 +0000
Message-ID: <121583.rc637588689@nixpkgs.nixlore.dev>
In-Reply-To: <121583.rc637565356@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.rc637565356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637588689
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -16,39 +16,98 @@ function clean_up() {
> [...]
> -    SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
> -
> -    # Clean up.
> -    rm -Rf "$EXTTMP"
> -    # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate.
> +    USE_MS_MKTPLC="false";
> +    local FETCHED_JSON_STRING="";
> +    if test $# -ge 3 && test -n $3 && test $3 = "true"; then

Would it be okay to use `[`?
