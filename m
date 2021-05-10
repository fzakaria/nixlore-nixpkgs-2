From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Mon, 10 May 2021 12:46:50 +0000
Message-ID: <122442.c836656757@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#issuecomment-836656757
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Executing pytestCheckPhase
patching script interpreter paths in src/ansiblelint/__main__.py
src/ansiblelint/__main__.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/bin/python"
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --no-success-flaky-report
  inifile: /build/ansible-lint-5.0.8/pytest.ini
  rootdir: /build/ansible-lint-5.0.8

builder for '/nix/store/64lccdvjdlg78iafybg4j6184isan3xa-python3.8-ansible-lint-5.0.8.drv' failed with exit code 4
```

Missing `flaky` in checkInputs: https://github.com/ansible-community/ansible-lint/blob/4de1b71cc3335672105474a7300b7e294df01983/pytest.ini#L10-L11

As you are on darwin the tests are disabled over there, maybe check if that is still necessary?
