From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.parse: 1.16.0 -> 1.18.0, python-docx: run behave tests
Date: Sun, 13 Sep 2020 11:58:26 +0000
Message-ID: <97737.c691662329@nixpkgs.nixlore.dev>
In-Reply-To: <97737@nixpkgs.nixlore.dev>
References: <97737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97737#issuecomment-691662329
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `behave` fails to build for me on macos 10.14:

@risicle I tried several times building both `python38Packages.behave` and, as in your example, `python37Packages.behave` but unfortunately I couldn't reproduce the issue using fresh Nix install on macOS 10.14.6 18G6020 :( 

Probably we could ping someone maintaining nixpkgs on darwin to continue investigating?

In the meantime, could you please check that changing `pytest` command to the following fixes the build for you:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/behave/default.nix#L33
```
pytest tests -k "not test_step_decorator_async_run_until_complete"
```
