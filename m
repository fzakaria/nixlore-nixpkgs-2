From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Thu, 07 Jan 2021 13:32:02 +0000
Message-ID: <107836.rc553328109@nixpkgs.nixlore.dev>
In-Reply-To: <107836.patch.76b4a48399a7@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.patch.76b4a48399a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r553328109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix b/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ qmake ];
> +
> +  postPatch = ''
> +    substituteInPlace dbus.pro --replace ' tests' ""
> +    substituteInPlace src/nemo-dbus/nemo-dbus.pro --replace /usr $out
> +    substituteInPlace src/nemo-dbus/nemo-dbus.pro \
> +      --replace '$$[QT_INSTALL_LIBS]' $out'/lib'

```suggestion
    substituteInPlace src/nemo-dbus/nemo-dbus.pro \
      --replace /usr $out
      --replace '$$[QT_INSTALL_LIBS]' $out'/lib'
```
