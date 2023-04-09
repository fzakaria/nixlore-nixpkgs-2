From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sun, 09 Apr 2023 13:51:54 +0000
Message-ID: <225161.rc1161289731@nixpkgs.nixlore.dev>
In-Reply-To: <225161.rc1161133131@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.rc1161133131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161289731
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mv cursors icons
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/share
> +    cp -r Kvantum aurorae color-schemes icons konsole plasma sddm $out/share

This puts it in `share/themes` because its the location GTK themes are expected to be. Likewise, Kvantum is expected in `share/Kvantum` and so on.
