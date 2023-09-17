From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Sun, 17 Sep 2023 09:32:16 +0000
Message-ID: <221156.rc1328069389@nixpkgs.nixlore.dev>
In-Reply-To: <221156.rc1303665410@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev> <221156.rc1303665410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#discussion_r1328069389
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -50,52 +54,101 @@ in
> [...]
> +          jq --sort-keys . $f | sponge $f
> +        done
>        '';
> +
> +      dontFixup = true;
> +      outputHashMode = "recursive";
> +      outputHash = "sha256-iQsCgx1J+Rd706jtG7X0/bXPP4GuugCV1T8cUl+xabM=";
>      };

@lilyinstarlight Kindly ping :). Instead of waiting for a "proper" solution forever, I thought it's better to merge this to unblock the update of this security-essential program.

This workground works well for a long time and I bet it will work much better than a home-made, broken by design "proper" fetcher. And I don't understand why a home-made fetcher is better. If pnpm decides to change the format of the local store, then no matter how we fetch the data, we need to change our code. Instead, we can pin the pnpm version so that the format won't be changed.
