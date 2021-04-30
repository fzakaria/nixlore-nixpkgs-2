From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Fri, 30 Apr 2021 04:09:22 +0000
Message-ID: <120684.c829791003@nixpkgs.nixlore.dev>
In-Reply-To: <120684@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#issuecomment-829791003
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The files are being ignored because we are running in the `/build/` directory and that matches the `DEFAULT_EXCLUDES` regex.

```python
DEFAULT_EXCLUDES = r"/(\.direnv|\.eggs|\.git|\.hg|\.mypy_cache|\.nox|\.tox|\.venv|venv|\.svn|_build|buck-out|build|dist)/"  # noqa: B950
```

https://github.com/psf/black/blob/04fd4432f6c6007e419d7174930569a75ea60fed/src/black/__init__.py#L85
