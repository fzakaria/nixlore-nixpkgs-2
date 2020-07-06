From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 2.0.1
Date: Mon, 06 Jul 2020 06:53:50 +0000
Message-ID: <91647.rc450017452@nixpkgs.nixlore.dev>
In-Reply-To: <91647.patch.313959727797@nixpkgs.nixlore.dev>
References: <91647@nixpkgs.nixlore.dev> <91647.patch.313959727797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91647#discussion_r450017452
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/whisper/default.nix b/pkgs/applications/science/biology/whisper/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    # disable default static linking
> +    sed -i 's/ -static / /' makefile
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp whisper whisper-index $out/bin

```suggestion
    runHook preInstall

    install -Dt $out/bin whisper whisper-index

    runHook postInstall
```
