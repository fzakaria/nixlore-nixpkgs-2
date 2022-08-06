From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sat, 06 Aug 2022 18:47:07 +0000
Message-ID: <180469.rc939560898@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r939560898
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/update.sh b/pkgs/servers/authelia/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +fetch_html() {
> +    nix hash to-sri --type sha256 "$(nix-prefetch-url "https://github.com/authelia/authelia/releases/download/v${1}/authelia-v${1}-public_html.tar.gz")"
> +}
> +
> +OLD_HTML_VERSION=$(nix-instantiate --eval --strict -E "with import ./. {}; authelia.version" | tr -d '"')
> +OLD_HTML_SHA=$(fetch_html "${OLD_HTML_VERSION}")
> +
> +nix-update authelia

`nix-update` needs to be added to the nix-shell shebang line, right?
