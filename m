From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Tue, 12 Jan 2021 06:39:10 +0000
Message-ID: <104919.c758441324@nixpkgs.nixlore.dev>
In-Reply-To: <104919@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#issuecomment-758441324
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that the google-api-python-client package is broken:
```
Traceback (most recent call last):
  File "/nix/store/z9w9j2bhp4fimn1kcpw1ijyvzpgn5vib-git-annex-remote-googledrive-1.2.3/bin/.git-annex-remote-googledrive-wrapped", line 6, in <module>
    from git_annex_remote_googledrive.run import main
  File "/nix/store/z9w9j2bhp4fimn1kcpw1ijyvzpgn5vib-git-annex-remote-googledrive-1.2.3/lib/python3.8/site-packages/git_annex_remote_googledrive/run.py", line 22, in <module>
    from drivelib import __version__ as drivelib_version
  File "/nix/store/qpmhxwc88p0l59fy6ncpblkww879vh1s-drivelib-0.2.0/lib/python3.8/site-packages/drivelib/__init__.py", line 5, in <module>
    from .drive import *
  File "/nix/store/qpmhxwc88p0l59fy6ncpblkww879vh1s-drivelib-0.2.0/lib/python3.8/site-packages/drivelib/drive.py", line 15, in <module>
    from googleapiclient.discovery import build
  File "/nix/store/d7v837yx4mpi6arncnjjkgkgmppfzv8f-python3.8-google-api-python-client-1.12.8/lib/python3.8/site-packages/googleapiclient/discovery.py", line 68, in <module>
    from googleapiclient.http import build_http
  File "/nix/store/d7v837yx4mpi6arncnjjkgkgmppfzv8f-python3.8-google-api-python-client-1.12.8/lib/python3.8/site-packages/googleapiclient/http.py", line 67, in <module>
    from googleapiclient.model import JsonModel
  File "/nix/store/d7v837yx4mpi6arncnjjkgkgmppfzv8f-python3.8-google-api-python-client-1.12.8/lib/python3.8/site-packages/googleapiclient/model.py", line 30, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
It's missing a dependency on setuptools.
