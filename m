From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering issues with anki/anki-bin
Date: Fri, 23 Jul 2021 12:41:13 +0000
Message-ID: <131063.c885610352@nixpkgs.nixlore.dev>
In-Reply-To: <131063@nixpkgs.nixlore.dev>
References: <131063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131063#issuecomment-885610352
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've just tried it with the latest  master in a pure shell.
``` 
[hiro@Lobsang:~/src/nixpkgs]$ nix-shell --pure -p anki-bin -I nixpkgs=/home/hiro/src/nixpkgs/

[nix-shell:~/src/nixpkgs]$ anki
Traceback (most recent call last):
  File "anki/__init__.py", line 14, in <module>
UnicodeEncodeError: 'ascii' codec can't encode characters in position 0-2: ordinal not in range(128)

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "runanki.py", line 3, in <module>
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "/home/dae/venv/lib/python3.8/site-packages/PyInstaller-4.0.dev0+g2886519-py3.8.egg/PyInstaller/loader/pyimod03_importers.py", line 625, in exec_module
  File "aqt/__init__.py", line 15, in <module>
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "/home/dae/venv/lib/python3.8/site-packages/PyInstaller-4.0.dev0+g2886519-py3.8.egg/PyInstaller/loader/pyimod03_importers.py", line 625, in exec_module
  File "anki/__init__.py", line 16, in <module>
Exception: Anki requires a UTF-8 locale.
[5] Failed to execute script runanki
 ```
