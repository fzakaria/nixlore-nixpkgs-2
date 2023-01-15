From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 12:35:54 +0000
Message-ID: <210873.rc1070581741@nixpkgs.nixlore.dev>
In-Reply-To: <210873.rc1070581322@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev> <210873.rc1070581322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#discussion_r1070581741
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
> @@ -12,6 +12,15 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preInstall
> 
> +    # remove non-essential plugins and themes
> +    rm -r wp-content/{plugins,themes}
> +    mkdir wp-content/plugins
> +    cat << EOF > wp-content/plugins/index.php
> +    <?php
> +    // Silence is golden.

I am unclear, I assumed it was something to signal to wordpress that the directory contained php things, but your reasoning seems more sane.

either way, it existed before, and either I need to back it up, delete around it, or recreate it when I am done. open to either the former or latter, but deleting around it is pretty error prone, if upstream adds more junk in.
