From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 04 Jul 2021 21:44:01 +0000
Message-ID: <119719.c873668114@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-873668114
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error from seahub starting up:
```
 Traceback (most recent call last):
   File "/nix/store/ms54pxzwbmyvqd4vlcapyk2cyi57dqds-python3.8-gunicorn-20.0.4/bin/.gunicorn-wrapped", line 9, in <module>
     sys.exit(run())
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/app/wsgiapp.py", line 58, in run
     WSGIApplication("%(prog)s [OPTIONS] [APP_MODULE]").run()
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/app/base.py", line 228, in run
     super().run()
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/app/base.py", line 72, in run
     Arbiter(self).run()
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/arbiter.py", line 58, in __init__
     self.setup(app)
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/arbiter.py", line 118, in setup
     self.app.wsgi()
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/app/base.py", line 67, in wsgi
     self.callable = self.load()
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/app/wsgiapp.py", line 49, in load
     return self.load_wsgiapp()
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/app/wsgiapp.py", line 39, in load_wsgiapp
     return util.import_app(self.app_uri)
   File "/nix/store/5y6gm9svql63zjdl0mxvk60dj9f5cvm7-python3-3.8.9-env/lib/python3.8/site-packages/gunicorn/util.py", line 358, in import_app
     mod = importlib.import_module(module)
   File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/importlib/__init__.py", line 127, in import_module
     return _bootstrap._gcd_import(name[level:], package, level)
   File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
   File "<frozen importlib._bootstrap>", line 991, in _find_and_load
   File "<frozen importlib._bootstrap>", line 961, in _find_and_load_unlocked
   File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
   File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
   File "<frozen importlib._bootstrap>", line 991, in _find_and_load
   File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
   File "<frozen importlib._bootstrap>", line 671, in _load_unlocked
   File "<frozen importlib._bootstrap_external>", line 783, in exec_module
   File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
   File "/nix/store/1p5zwyhqim644ayryb2llv130g0w90na-python3.8-seahub-8.0.5/seahub/__init__.py", line 2, in <module>
     from .signals import repo_created, repo_deleted, clean_up_repo_trash, \
   File "/nix/store/1p5zwyhqim644ayryb2llv130g0w90na-python3.8-seahub-8.0.5/seahub/signals.py", line 2, in <module>
     import django.dispatch
 ModuleNotFoundError: No module named 'django'
```
I wonder if its related to the `PYTHONPATH` setting in the systemd service file.
