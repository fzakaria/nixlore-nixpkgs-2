From: "J4NV5" <J4NV5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 12 Nov 2021 03:41:39 +0000
Message-ID: <133984.c966795770@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-966795770
X-GitHub-Login: J4NV5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.sr.ht/~sircmpwn/sr.ht-dev/%3C20210527000914.170829-1-admin%40xenrox.net%3E#%3CCBNLDA78STJ5.2JCL50DHQIRE0@taiga%3E the error i am seeing pertains to this. After the switch to flask 2.0.

EDIT:
Sorry, that may be a symptom just as Drew said, flask being upgraded but sourcehut having failed to upgrade.

Here's the actual error log when the upgrade fails:
```
Nov 12 04:58:45 server yz9sndz24i1xp2582pm570zw2gpsjjvn-metasrht-credentials[924956]: + gawk '{ if (match($0,/^([^=]+=)<(.+)/,m)) { getline f < m[2]; print m[1] f } else print $0 }' /nix/store/g2012znvv7v6g40xmjbcn3i5badfiq2z->
  Nov 12 04:58:45 server yz9sndz24i1xp2582pm570zw2gpsjjvn-metasrht-credentials[924957]: + install -o metasrht -g root -m 400 /dev/stdin /run/sourcehut/metasrht/config.ini
  Nov 12 04:58:45 server metasrht-pre-start[924959]: + cd /run/sourcehut/metasrht
  Nov 12 04:58:45 server metasrht-pre-start[924959]: + test '!' -e /var/lib/sourcehut/metasrht/db
  Nov 12 04:58:45 server metasrht-pre-start[924968]: ++ cat /var/lib/sourcehut/metasrht/db
  Nov 12 04:58:45 server metasrht-pre-start[924959]: + '[' 0.53.14 '!=' 0.56.18 ']'
  Nov 12 04:58:45 server metasrht-pre-start[924959]: + /nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/bin/metasrht-migrate -a upgrade head
  Nov 12 04:58:49 server metasrht-pre-start[924970]: Traceback (most recent call last):
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/fdbf6hb47dijri0irk0vbkr6a864rd54-python3.9-metasrht-0.56.18/bin/.metasrht-migrate-wrapped", line 6, in <module>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     alembic("meta.sr.ht", metasrht.alembic)
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/srht/database.py", line 119, in alembic
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     cmdline.run_cmd(config, options)
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/alembic/config.py", line 559, in run_cmd
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     fn(
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/alembic/command.py", line 320, in upgrade
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     script.run_env()
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/alembic/script/base.py", line 563, in run_env
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     util.load_python_file(self.dir, "env.py")
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/alembic/util/pyfiles.py", line 92, in load_python_file
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     module = load_module_py(module_id, path)
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/alembic/util/pyfiles.py", line 108, in load_module_py
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     spec.loader.exec_module(module)  # type: ignore
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "<frozen importlib._bootstrap_external>", line 850, in exec_module
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/metasrht/alembic/env.py", line 1, in <module>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     import metasrht.types
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/metasrht/types/__init__.py", line 1, in <module>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     from .user import *
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/metasrht/types/user.py", line 5, in <module>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     from srht.oauth import UserMixin, UserType
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/srht/oauth/__init__.py", line 3, in <module>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     from srht.crypto import fernet
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/srht/crypto.py", line 18, in <module>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     private_key = Ed25519PrivateKey.from_private_bytes(
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/cryptography/hazmat/primitives/asymmetric/ed25519.py", line 69, in from_priva>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     return backend.ed25519_load_private_bytes(data)
  Nov 12 04:58:49 server metasrht-pre-start[924970]:   File "/nix/store/9ag0vllb8fmyfn7pa7cfvqp3grskdwd8-python3-3.9.6-env/lib/python3.9/site-packages/cryptography/hazmat/backends/openssl/backend.py", line 2356, in ed25519_load_>
  Nov 12 04:58:49 server metasrht-pre-start[924970]:     raise ValueError("An Ed25519 private key is 32 bytes long")
  Nov 12 04:58:49 server metasrht-pre-start[924970]: ValueError: An Ed25519 private key is 32 bytes long
  Nov 12 04:58:50 server systemd[1]: metasrht.service: Control process exited, code=exited, status=1/FAILURE
```
EDIT 2: Ok. I know what the problem is. the new module wants a path for `oauth-client-secret`, but the path is read as a string into the sourcehut config ini files. whilst editing around the new errors (and it built successfully) my sourcehut ini's had paths in them, not secret keys.

EDIT 3: I get it now. You're also trying to fix another issue "sourcehut secrets" in store.  I'll have to update my secret scheme and try again I suppose.

Thanks for your work.
