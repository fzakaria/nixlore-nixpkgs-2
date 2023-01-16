From: "jgonyea" <jgonyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GameConqueror
Date: Mon, 16 Jan 2023 21:52:47 +0000
Message-ID: <107650.c1384603853@nixpkgs.nixlore.dev>
In-Reply-To: <107650@nixpkgs.nixlore.dev>
References: <107650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107650#issuecomment-1384603853
X-GitHub-Login: jgonyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found how to wrap the python package in the `buildInputs` stage, but now I'm running into gtk issues:
```
Traceback (most recent call last):
  File "/nix/store/9gd22ly8hyq7z7zirycgyrc73frsn48n-gameconqueror-0.17/share/gameconqueror/GameConqueror.py", line 35, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/kwsw90jz5adz7swvr58k8gi9pkgz6v4l-python3-3.10.9-env/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
I have `gtk` in the `buildInputs` stage, as well as `wrapGAppsHook` in the`nativeBuildInputs`, but nothing else I try seems to make it get past the error above when I attempt to run the application.  My latest attempt is at the link above
