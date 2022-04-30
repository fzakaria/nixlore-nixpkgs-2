From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Sat, 30 Apr 2022 17:31:11 +0000
Message-ID: <170952.rc862379126@nixpkgs.nixlore.dev>
In-Reply-To: <170952.rc862346952@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.rc862346952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862379126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ];
> +
> +  pythonPath = python3.withPackages (ps: with ps; [
> +    dbus-python
> +    nftables
> +    pygobject3
> +  ] ++ lib.optionals withGui [
> +    pyqt5

The GTK wrapper is only used that it can import libnotify.

Without it I got a similar error to:
```
Traceback (most recent call last):
  File "/nix/store/cmmngaplxh68bf3h9h689z4a92gqh3zx-mpdevil-1.1.1/bin/.mpdevil-wrapped", line 23, in <module>
    gi.require_version("Notify", "0.7")
  File "/nix/store/amydw6xlknv139g3ggh1h5hbv3na4yz0-python3.9-pygobject-3.40.1/lib/python3.9/site-packages/gi/
__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Notify not available
```
