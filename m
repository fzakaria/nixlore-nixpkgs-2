From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak kafka
Date: Wed, 26 Oct 2022 13:44:25 +0000
Message-ID: <197865.rc1005704681@nixpkgs.nixlore.dev>
In-Reply-To: <197865.rc1005597695@nixpkgs.nixlore.dev>
References: <197865@nixpkgs.nixlore.dev> <197865.rc1005597695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197865#discussion_r1005704681
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
> @@ -83,5 +83,7 @@ stdenv.mkDerivation rec {
>      maintainers = [ maintainers.ragge ];
>      platforms = platforms.unix;
>    };
> -  passthru = { inherit jdk17_headless; };
> +  passthru = {
> +    inherit jre; # Used by the NixOS module to select the supported jre
> +  };

(I don't mind, I'd just like to understand why rather than just blindly doing dark magic on your request :smile_cat:)
