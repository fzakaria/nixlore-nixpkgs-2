From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtg: unstable-2020-10-22 -> 0.5
Date: Tue, 06 Apr 2021 23:01:21 +0000
Message-ID: <118689.c814488170@nixpkgs.nixlore.dev>
In-Reply-To: <118689@nixpkgs.nixlore.dev>
References: <118689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118689#issuecomment-814488170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix the failing tests:
```
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
...............................................................................E...............................
======================================================================
ERROR: Failure: PermissionError ([Errno 13] Permission denied: '/homeless-shelter')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/1cb8wzfqlxv3xjbxcxsr6xd97yxixv59-python3.8-nose-1.3.7/lib/python3.8/site-packages/nose/failure.py", line 39, in runTest
    raise self.exc_val.with_traceback(self.tb)
  File "/nix/store/1cb8wzfqlxv3xjbxcxsr6xd97yxixv59-python3.8-nose-1.3.7/lib/python3.8/site-packages/nose/loader.py", line 416, in loadTestsFromName
    module = self.importer.importFromPath(
  File "/nix/store/1cb8wzfqlxv3xjbxcxsr6xd97yxixv59-python3.8-nose-1.3.7/lib/python3.8/site-packages/nose/importer.py", line 47, in importFromPath
    return self.importFromDir(dir_path, fqname)
  File "/nix/store/1cb8wzfqlxv3xjbxcxsr6xd97yxixv59-python3.8-nose-1.3.7/lib/python3.8/site-packages/nose/importer.py", line 94, in importFromDir
    mod = load_module(part_fqname, fh, filename, desc)
  File "/nix/store/1qkpav99nxjs14fswf78rhlq1xwhx5ch-python3-3.8.8/lib/python3.8/imp.py", line 234, in load_module
    return load_source(name, filename, file)
  File "/nix/store/1qkpav99nxjs14fswf78rhlq1xwhx5ch-python3-3.8.8/lib/python3.8/imp.py", line 171, in load_source
    module = _load(spec)
  File "<frozen importlib._bootstrap>", line 702, in _load
  File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 783, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/build/source/tests/core/test_versioning.py", line 21, in <module>
    from GTG.core import versioning
  File "/build/source/GTG/core/versioning.py", line 29, in <module>
    from GTG.core import datastore
  File "/build/source/GTG/core/datastore.py", line 43, in <module>
    class DataStore():
  File "/build/source/GTG/core/datastore.py", line 52, in DataStore
    def __init__(self, global_conf=CoreConfig()):
  File "/build/source/GTG/core/config.py", line 190, in __init__
    self._conf = open_config_file(self._conf_path)
  File "/build/source/GTG/core/config.py", line 79, in open_config_file
    os.makedirs(dirname)
  File "/nix/store/1qkpav99nxjs14fswf78rhlq1xwhx5ch-python3-3.8.8/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/1qkpav99nxjs14fswf78rhlq1xwhx5ch-python3-3.8.8/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/1qkpav99nxjs14fswf78rhlq1xwhx5ch-python3-3.8.8/lib/python3.8/os.py", line 223, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/homeless-shelter'

----------------------------------------------------------------------
Ran 111 tests in 0.181s

FAILED (errors=1)
```
