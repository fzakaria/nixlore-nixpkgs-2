From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate: init at 21.11.5
Date: Sun, 14 Nov 2021 22:34:35 +0000
Message-ID: <145153.c968376227@nixpkgs.nixlore.dev>
In-Reply-To: <145153@nixpkgs.nixlore.dev>
References: <145153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145153#issuecomment-968376227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is a pyqt app, so i tried wrapping but it still cannot find pyqt5
>
> ```
> $ ./result/usr/bin/stargate
> Adding PYTHONPATH /nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr
> Did not detect local development environment, trying system installation
> Adding PYTHONPATH /nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/share/stargate/stargate
> [2021-11-14 18:12:12,753] INFO /nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/bin/.stargate-wrapped: 72 - sys.argv == ['/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/bin/.stargate-wrapped']
> [2021-11-14 18:12:12,756] ERROR /nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/share/stargate/stargate/sglib/log.py: 90 - Traceback (most recent call last):
> 
>   File "/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/share/stargate/stargate/sgui/sgqt.py", line 7, in <module>
>     import PyQt6
> 
> ModuleNotFoundError: No module named 'PyQt6'
> 
> 
> During handling of the above exception, another exception occurred:
> 
> 
> Traceback (most recent call last):
> 
>   File "/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/bin/.stargate-wrapped", line 170, in <module>
>     main()
> 
>   File "/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/bin/.stargate-wrapped", line 167, in main
>     start_stargate()
> 
>   File "/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/bin/.stargate-wrapped", line 95, in start_stargate
>     app, scaler = _setup()
> 
>   File "/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/bin/.stargate-wrapped", line 73, in _setup
>     from sgui.sgqt import QApplication, QGuiApplication, QtCore
> 
>   File "/nix/store/l4kmk3654h6vyg4k3ayr86kc2avrqccb-stargate-21.11.5/usr/share/stargate/stargate/sgui/sgqt.py", line 11, in <module>
>     import PyQt5
> 
> ModuleNotFoundError: No module named 'PyQt5'
> ```
From the log it looks like it is messing with PYTHONPATH which we rely on to inject dependencies.
