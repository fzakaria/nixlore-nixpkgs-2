From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vk-messenger:_5.0.1_=E2=86=92_5.2.3,_enable_on_?= =?utf-8?q?darwin?=
Date: Mon, 18 Jan 2021 17:44:02 +0000
Message-ID: <102927.rc559721637@nixpkgs.nixlore.dev>
In-Reply-To: <102927.patch.65974d5f68b2@nixpkgs.nixlore.dev>
References: <102927@nixpkgs.nixlore.dev> <102927.patch.65974d5f68b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102927#discussion_r559721637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix b/pkgs/applications/networking/instant-messengers/vk-messenger/default.nix
> @@ -1,54 +1,74 @@
> [...]
> +
> +    nativeBuildInputs = [ rpmextract autoPatchelfHook wrapGAppsHook ];
> +    buildInputs = (with xorg; [
> +      libXdamage libXtst libXScrnSaver libxkbfile
> +    ]) ++ [
> +      gtk3 nss alsaLib
> +    ];
> +    runtimeDependencies = [ (lib.getLib udev) libnotify ];

```suggestion
    ]) ++ [ gtk3 nss alsaLib ];

    runtimeDependencies = [ (lib.getLib udev) libnotify ];
```
