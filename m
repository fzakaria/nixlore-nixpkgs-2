From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Fri, 17 Sep 2021 16:08:48 +0000
Message-ID: <95412.c921914764@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-921914764
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package works for me:

xournalpp:
![xournalpp](https://user-images.githubusercontent.com/6235312/133805964-5c5430b8-ec3a-43bd-904a-38f543fac300.png)

virt-manager:
![virt-manager](https://user-images.githubusercontent.com/6235312/133806063-a7014e90-ca8d-4d48-a0a8-357206513e04.png)

mate-terminal:
![mate-terminal](https://user-images.githubusercontent.com/6235312/133806877-2a50ed14-cc6f-4669-b5df-5131a353e3e8.png)

- Added 
  ```
    postInstall = ''
      glib-compile-schemas "$out/share/glib-2.0/schemas"
    '';
  ```
  and `glib` to `nativeBuildInputs` of this package

- Added this package to `environment.systemPackages`

- Ran `export XDG_DATA_DIRS=$XDG_DATA_DIRS:/run/current-system/sw/share/gsettings-schemas/appmenu-gtk3-module-0.7.6`, otherwise settings schema wont pick it up. This should be done by wrapGappsHook in case of package dependency on this package, but i was too lazy to rebuild xournalpp/virt-manager/mate-terminal to wrap it with appmenu module
