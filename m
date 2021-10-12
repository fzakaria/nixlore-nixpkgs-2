From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-desktop: init at 3.5.7
Date: Tue, 12 Oct 2021 13:08:17 +0000
Message-ID: <141362.rc727119836@nixpkgs.nixlore.dev>
In-Reply-To: <141362.patch.54294332aaa7@nixpkgs.nixlore.dev>
References: <141362@nixpkgs.nixlore.dev> <141362.patch.54294332aaa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141362#discussion_r727119836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat-desktop/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +       mv opt $out
> +       mv usr/share $out
> +       mkdir $out/bin
> +       ln -s $out/opt/Rocket.Chat/rocketchat-desktop $out/bin/rocketchat-desktop
> +       runHook postInstall
> +     '';
> +
> +     postFixup = let libpath = libPathNative {packages = buildInputs; }; in ''

```suggestion
     postFixup = let
       libpath = libPathNative { packages = buildInputs; };
     in ''
```
