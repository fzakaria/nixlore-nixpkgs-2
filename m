From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Mon, 08 Mar 2021 20:57:28 +0000
Message-ID: <115261.rc589742716@nixpkgs.nixlore.dev>
In-Reply-To: <115261.rc588910567@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.rc588910567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r589742716
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "obdasystems";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "12j77bbva5py9bd57c80cmjvf8vll40h19n81h16lvv2r2r7jynh";
> +  };
> +
> +  propagatedBuildInputs = [
> +    qt5.full

Everything works fine with qt5.full. With qt5.qtbase, there's the following error:

```
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```

After setting, `dontWrapQtApps` to `false`, I then get the following error:

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

Do you know how to solve this. I'm not very familiar with Qt.
