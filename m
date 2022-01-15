From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox_decrypt: init at unstable-2021-12-29
Date: Sat, 15 Jan 2022 20:23:35 +0000
Message-ID: <154637.rc785348706@nixpkgs.nixlore.dev>
In-Reply-To: <154637.patch.c0da379c1c82@nixpkgs.nixlore.dev>
References: <154637@nixpkgs.nixlore.dev> <154637.patch.c0da379c1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154637#discussion_r785348706
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ wrapPython ];
> +
> +  buildInputs = [ nss ];
> +
> +  installPhase = ''
> +    install -Dm 0755 firefox_decrypt.py "$out/bin/firefox_decrypt"
> +  '';

```suggestion
  installPhase = ''
    runHook preBuild
    
    install -Dm 0755 firefox_decrypt.py "$out/bin/firefox_decrypt"
    
    runHook postBuild
  '';
```
This is done so that when users overlay the package, they can expect all phases to be run
