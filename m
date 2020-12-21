From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Mon, 21 Dec 2020 05:32:46 +0000
Message-ID: <106638.rc546516823@nixpkgs.nixlore.dev>
In-Reply-To: <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev> <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#discussion_r546516823
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -0,0 +1,67 @@
> [...]
> +    url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-mac.dmg";
> +    sha256 = "1i6iidm5h8r9g801mvqxi2av03qdw3lr28056fv5ixnb5dq2wqim";
> +  };
> +
> +  meta = with lib; {
> +    inherit (anki.meta) license homepage description longDescription;
> +    name = "anki-bin";
> +    inherit version; # FIXME buildFHSUserEnv doesn't take a version argument

Probably there isn't much point to have these two lines. This can only create confusion because it is inconsistent with the actual store path.
