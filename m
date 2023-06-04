From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-chat-exporter: init at 0.9.1
Date: Sun, 04 Jun 2023 22:31:40 +0000
Message-ID: <232720.rc1217219514@nixpkgs.nixlore.dev>
In-Reply-To: <232720.rc1208612796@nixpkgs.nixlore.dev>
References: <232720@nixpkgs.nixlore.dev> <232720.rc1208612796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232720#discussion_r1217219514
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

We don't need to that. It only adds confusion here.
