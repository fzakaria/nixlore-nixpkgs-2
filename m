From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tncattach: init at 0.1.9
Date: Wed, 14 Sep 2022 11:15:26 +0000
Message-ID: <191103.rc970670722@nixpkgs.nixlore.dev>
In-Reply-To: <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
References: <191103@nixpkgs.nixlore.dev> <191103.patch.7333590cb818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191103#discussion_r970670722
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tncattach/default.nix b/pkgs/applications/radio/tncattach/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    install -Dm755 tncattach -t $out/bin
> +    installManPage tncattach.8
> +  '';

One more minor thing:
```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 tncattach -t $out/bin
    installManPage tncattach.8
    runHook postInstall
  '';
```
