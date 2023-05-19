From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Fri, 19 May 2023 01:40:12 +0000
Message-ID: <232720.rc1198464781@nixpkgs.nixlore.dev>
In-Reply-To: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1198464781
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-DvCYMfR9GgdP9rVpcoIR5nG9b4ToOBMG1a9OTvjfIiU=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages;
> +    ([ bleach jinja2 ] ++ (lib.optionals (withEncryptedAndroid || withCrypt15) [
> +      pycryptodome
> +      javaobj-py3
> +    ]) ++ (lib.optionals (withCrypt12 || withCrypt14) [ pycryptodome ]));

```suggestion
  propagatedBuildInputs = with python3Packages; [
    bleach
    jinja2
  ] ++ lib.optionals (withEncryptedAndroid || withCrypt15) [
    pycryptodome
    javaobj-py3
  ] ++ lib.optionals (withCrypt12 || withCrypt14) [
    pycryptodome
  ];
```
One item per line here too.
