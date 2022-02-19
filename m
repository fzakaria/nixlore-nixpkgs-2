From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Sat, 19 Feb 2022 00:44:37 +0000
Message-ID: <160782.rc810417493@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.0686582d8c05@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.0686582d8c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810417493
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsciter/default.nix b/pkgs/development/libraries/libsciter/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [ glib cairo libuuid pango gtk3 ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -m755 -D $src $out/lib/libsciter-gtk.so
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -m755 -D $src $out/lib/libsciter-gtk.so
  
    runHook postInstall
  '';
```
