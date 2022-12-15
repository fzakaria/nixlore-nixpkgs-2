From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Thu, 15 Dec 2022 22:20:35 +0000
Message-ID: <201780.rc1050193967@nixpkgs.nixlore.dev>
In-Reply-To: <201780.patch.80df9ff90d35@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.patch.80df9ff90d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1050193967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
> @@ -0,0 +1,43 @@
> [...]
> +          hash = "sha256-dcN62tA05HH1RTvG0puonJjKMQn1EouA8iuz82vh2aU=";
> +        })
> +      ];
> +    in rustPlatform.buildRustPackage {
> +      pname = "${pname}-test_client";
> +      inherit src version;
> +
> +      cargoPatches = patches;

```suggestion
    test_client = rustPlatform.buildRustPackage {
      pname = "${pname}-test_client";
      inherit src version;

      cargoPatches = [
        # fix test client not being able to connect
        (fetchpatch {
          url = "https://github.com/nextcloud/notify_push/commit/03aa38d917bfcba4d07f72b6aedac6a5057cad81.patch";
          hash = "sha256-dcN62tA05HH1RTvG0puonJjKMQn1EouA8iuz82vh2aU=";
        })
      ];
```
