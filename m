From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve: init at 1.0.0
Date: Mon, 17 Oct 2022 07:13:20 +0000
Message-ID: <195940.c1280393627@nixpkgs.nixlore.dev>
In-Reply-To: <195940@nixpkgs.nixlore.dev>
References: <195940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195940#issuecomment-1280393627
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > try to fix or remove the checkPhase?

Removed:

```
checkInputs = [ tox tomli pytest setuptools ];
  checkPhase = ''
    PYVER=$(python --version | cut -d ' ' -f 2 | cut -d '.' -f 1,2 | tr -d '.')
    # FIXME tox insists on calling pip which tries to download setuptools...
    # TOX_TESTENV_PASSENV="PYTHONPATH SETUPTOOLS_SCM_PRETEND_VERSION" tox -v -e py$PYVER
  '';
```
