From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radianWrapper: Explicitly set R_HOME and always have R in buildInputs
Date: Wed, 19 Apr 2023 22:40:02 +0000
Message-ID: <226447.r1392974652@nixpkgs.nixlore.dev>
In-Reply-To: <226447@nixpkgs.nixlore.dev>
References: <226447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226447#pullrequestreview-1392974652
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The problem doesn't seem to be resolved by this patch:
```
❯ nix shell -f . radianWrapper -c radian
Traceback (most recent call last):
  File "/nix/store/1jg72wki1ajjrg5pgllxayiiz4ibzwpy-python3.10-radian-0.6.4/bin/.radian-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/1jg72wki1ajjrg5pgllxayiiz4ibzwpy-python3.10-radian-0.6.4/lib/python3.10/site-packages/radian/app.py", line 52, in main
    r_home = Rhome()
  File "/nix/store/hzr9wissj81ji3czdl8vzxcq0ia3mhzr-python3.10-rchitect-0.3.40/lib/python3.10/site-packages/rchitect/utils.py", line 85, in Rhome
    raise RuntimeError("Cannot determine R HOME.")
RuntimeError: Cannot determine R HOME.
```
