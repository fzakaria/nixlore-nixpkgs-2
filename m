From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad.openvpn-mullvad: 2.5.3 -> 2.6.0
Date: Sun, 09 Jul 2023 21:48:24 +0000
Message-ID: <242385.rc1257547006@nixpkgs.nixlore.dev>
In-Reply-To: <242385.patch.6957eb64cd01@nixpkgs.nixlore.dev>
References: <242385@nixpkgs.nixlore.dev> <242385.patch.6957eb64cd01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242385#discussion_r1257547006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
> @@ -16,68 +15,82 @@ openvpn.overrideAttrs (oldAttrs:
> [...]
> +      })
> +      (fetchMullvadPatch {
> +        # "Remove libnsl dep"
> +        commit = "845727e01ab3ec9bd58fcedb31b3cf2ebe2d5226";
> +        sha256 = "sha256-Via62wKVfMWHTmO7xIXXO7b5k0KYHs1D0JVg3qnXkeM=";
>        })
>      ];
> +    postPatch = oldAttrs.postPatch or [ ] ++ [ "rm ./configure" ];

```suggestion
    postPatch = oldAttrs.postPatch or "" ++ ''
      rm ./configure
    '';
```
