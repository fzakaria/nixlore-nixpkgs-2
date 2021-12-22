From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Wed, 22 Dec 2021 15:34:49 +0000
Message-ID: <129425.c999664234@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-999664234
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this on release-21.11. I don't want to opt-in to declarative config yet (ref. https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-876447265), but it's good to know there's a workaround.

I tried fixing the out-of-the-box experience by adding missing deps. I got this far:

```patch
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 695febd118c..a37aceb6d7a 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -233,6 +233,15 @@ in with py.pkgs; buildPythonApplication rec {
     yarl
     # Not in setup.py, but used in homeassistant/util/package.py
     setuptools
+    # Not in setup.py, but used by NixOS services.home-assistant.enable = true.
+    aiodiscover
+    aiohttp-cors
+    gtts
+    hass-nabucasa
+    ifaddr
+    mutagen
+    pillow
+    sqlalchemy
   ] ++ lib.optionals (pythonOlder "3.9") [
     backports-zoneinfo
   ] ++ componentBuildInputs ++ extraBuildInputs;
~
```

...but there's still something missing:

```
systemd[1]: Started Home Assistant.
hass[2292300]: 2021-12-22 16:08:59 WARNING (MainThread) [homeassistant.bootstrap] Skipping pip installation of required modules. This may cause issues
hass[2292300]: 2021-12-22 16:09:00 WARNING (Recorder) [homeassistant.components.recorder.util] The system could not validate that the sqlite3 database at //var/lib/hass/home-assistant_v2.db>
hass[2292300]: 2021-12-22 16:09:00 WARNING (Recorder) [homeassistant.components.recorder.util] Ended unfinished session (id=1 from 2021-12-22 14:30:16.118830)
hass[2292300]: 2021-12-22 16:09:01 ERROR (MainThread) [homeassistant.setup] Error during setup of component frontend
hass[2292300]: Traceback (most recent call last):
hass[2292300]:   File "/nix/store/znmpmnfvs3g0slmk4d5a62qrqzz1cjs4-homeassistant-2021.11.5/lib/python3.9/site-packages/homeassistant/setup.py", line 254, in _async_setup_component
hass[2292300]:     result = await task
hass[2292300]:   File "/nix/store/znmpmnfvs3g0slmk4d5a62qrqzz1cjs4-homeassistant-2021.11.5/lib/python3.9/site-packages/homeassistant/components/frontend/__init__.py", line 346, in async_set>
hass[2292300]:     root_path = _frontend_root(repo_path)
hass[2292300]:   File "/nix/store/znmpmnfvs3g0slmk4d5a62qrqzz1cjs4-homeassistant-2021.11.5/lib/python3.9/site-packages/homeassistant/components/frontend/__init__.py", line 321, in _frontend>
hass[2292300]:     import hass_frontend
hass[2292300]: ModuleNotFoundError: No module named 'hass_frontend'
```

A bit of context around that traceback:

```
315 def _frontend_root(dev_repo_path: str | None) -> pathlib.Path:
316     """Return root path to the frontend files."""
317     if dev_repo_path is not None:
318         return pathlib.Path(dev_repo_path) / "hass_frontend"
319     # Keep import here so that we can import frontend without installing reqs
320     # pylint: disable=import-outside-toplevel
321     import hass_frontend
322 
323     return cast(pathlib.Path, hass_frontend.where())
```

I'm guessing it shouldn't have tried to `import hass_frontend` but instead `return pathlib.Path(dev_repo_path) / "hass_frontend"` on line 318.
