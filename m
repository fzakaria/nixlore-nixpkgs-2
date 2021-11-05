From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Fri, 05 Nov 2021 13:36:40 +0000
Message-ID: <124378.rc743666824@nixpkgs.nixlore.dev>
In-Reply-To: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r743666824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/gopkg.nix b/pkgs/servers/sql/cockroachdb/gopkg.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" "man" ];
> +
> +  # fails with `GOFLAGS=-trimpath`
> +  allowGoReference = true;
> +  preFixup = ''
> +    find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +

Can we add it to nativeBuildInputs?
