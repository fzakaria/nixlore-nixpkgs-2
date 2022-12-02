From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: init at 3.12.0a2
Date: Fri, 02 Dec 2022 12:50:37 +0000
Message-ID: <203468.c1335182753@nixpkgs.nixlore.dev>
In-Reply-To: <203468@nixpkgs.nixlore.dev>
References: <203468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203468#issuecomment-1335182753
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says adae7334e4a639804ae5735ce6e1dee5eae1c951 `python312: init at 3.12.0a2` broke `python3Packages.dbus-python`:

```
python3.10-dbus-python> configure: error: in `/build/dbus-python-1.2.18':
python3.10-dbus-python> configure: error:
python3.10-dbus-python>   Could not link test program to Python. Maybe the main Python library has been
python3.10-dbus-python>   installed in some non-standard library path. If so, pass it to configure,
python3.10-dbus-python>   via the LIBS environment variable.
python3.10-dbus-python>   Example: ./configure LIBS="-L/usr/non-standard-path/python/lib"
python3.10-dbus-python>   ============================================================================
```

Not sure why change in `3.12` affects `3.10` packages.
