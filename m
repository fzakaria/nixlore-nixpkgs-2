From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: unstable-2021-04-22 -> unstable-2021-06-01
Date: Tue, 01 Jun 2021 11:22:39 +0000
Message-ID: <125196.rc643013095@nixpkgs.nixlore.dev>
In-Reply-To: <125196.patch.4d000fbd2b44@nixpkgs.nixlore.dev>
References: <125196@nixpkgs.nixlore.dev> <125196.patch.4d000fbd2b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125196#discussion_r643013095
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kile-wl/default.nix b/pkgs/applications/misc/kile-wl/default.nix
> @@ -1,20 +1,27 @@
> [...]
> -  cargoSha256 = "sha256-TEgIiw/XTDUOe9K7agHWI86f88w+eDJ332V0CgNHtfo=";
> +  cargoSha256 = "sha256-FcmYQ9e+oUz1WGE8pI/F8gm/y/nFS0O7W5FiUWpY3Js=";
> +
> +  nativeBuildInputs = [ scdoc ];
> +
> +  postInstall = ''
> +    mkdir -p "$out/usr/share/man/man1"
> +    install -Dm644 doc/*.1.gz "$out/share/man/man1/"

```suggestion
    mkdir -p $out/share/man
    scdoc < doc/kile.1.scd > $out/share/man/kile.1
```
