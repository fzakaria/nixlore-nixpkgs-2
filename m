From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip broken with strict version check
Date: Wed, 02 Nov 2022 13:09:55 +0000
Message-ID: <198059.c1300383850@nixpkgs.nixlore.dev>
In-Reply-To: <198059@nixpkgs.nixlore.dev>
References: <198059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198059#issuecomment-1300383850
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed on the `pypa/pip` repo mentioned above, this issue was just fixed a few weeks ago with the release of pip `22.3`.

To make sure pip version check error was also fixed on NixOS by the new release, I applied manually the patch by replacing `entrypoint.py` on my local `22.2.2` pip installation. Worked like a charm, we can resolve and close this issue.

  Patched pip install```
$  pip install --user rich
Collecting rich
  Using cached rich-12.6.0-py3-none-any.whl (237 kB)
Collecting pygments<3.0.0,>=2.6.0
  Using cached Pygments-2.13.0-py3-none-any.whl (1.1 MB)
Collecting commonmark<0.10.0,>=0.9.0
  Using cached commonmark-0.9.1-py2.py3-none-any.whl (51 kB)
Installing collected packages: commonmark, pygments, rich
Successfully installed commonmark-0.9.1 pygments-2.13.0 rich-12.6.0

[notice] A new release of pip available: 22.2.2 -> 22.3
[notice] To update, run: python3.10 -m pip install --upgrade pip
  ```
