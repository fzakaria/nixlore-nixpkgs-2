From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Sun, 28 May 2023 17:49:31 +0000
Message-ID: <232720.rc1208612796@nixpkgs.nixlore.dev>
In-Reply-To: <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.patch.a043fafe3dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1208612796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/whatsapp-chat-exporter/default.nix b/pkgs/tools/misc/whatsapp-chat-exporter/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    bleach
> +    jinja2
> +  ] ++ lib.optionals (withEncryptedAndroid || withCrypt15) [
> +    pycryptodome
> +    javaobj-py3
> +  ] ++ lib.optionals (withCrypt12 || withCrypt14) [
> +    pycryptodome

```suggestion
    javaobj-py3
    pycryptodome
```
we can't just do this and remove all options from this package?
