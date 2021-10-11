From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 11 Oct 2021 15:00:07 +0000
Message-ID: <119110.rc726196905@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc726094980@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc726094980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r726196905
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +        bcrypt_lib = fetchurl {
> +          url = "https://github.com/kelektiv/node.bcrypt.js/releases/download/v${bcrypt_version}/bcrypt_lib-v${bcrypt_version}-napi-v3-linux-x64-glibc.tar.gz";
> +          sha256 = "3R3dBZyPansTuM77Nmm3f7BbTDkDdiT2HQIrti2Ottc=";
> +        };
> +      in ''
> +        if [ "${bcrypt_version}" != "$(cat package.json | ${jq}/bin/jq -r .version)" ]; then
> +          echo "Mismatching version please update bcrypt in derivation"
> +          false

This doesn't have the same effect, as it exits with true rather than false.

I'm not sure if it matters in this case, but you should probably add more detailed explanations for behavior-changing suggestions like these
