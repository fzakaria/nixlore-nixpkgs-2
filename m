From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guake: 3.6.3 -> 3.9.0
Date: Wed, 12 Oct 2022 04:36:45 +0000
Message-ID: <195210.c1275576824@nixpkgs.nixlore.dev>
In-Reply-To: <195210@nixpkgs.nixlore.dev>
References: <195210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195210#issuecomment-1275576824
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing this on KDE the app starts, but doesn't seem to register the hotkey. Manually running `guake-toggle` works.
Errors on startup:
```
Loading Gnome schema from: /nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/share/gsettings-schemas/guake-3.9.0/glib-2.0/schemas/
Schema from old guake version detected, regenerating schema
(...)
dbus.exceptions.DBusException: org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
Compiling schema: /nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/share/gsettings-schemas/guake-3.9.0/glib-2.0/schemas/
(...)
Failed to create file “/nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/share/gsettings-schemas/guake-3.9.0/glib-2.0/schemas/gschemas.compiled.OVBAU1”: Permission denied
(...)
Traceback (most recent call last):
  File "/nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/lib/python3.10/site-packages/guake/guake_app.py", line 125, in __init__
    try_to_compile_glib_schemas()
  File "/nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/lib/python3.10/site-packages/guake/paths.py", line 96, in try_to_compile_glib_schemas
    subprocess.check_call(["glib-compile-schemas", "--strict", SCHEMA_DIR])
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/subprocess.py", line 369, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['glib-compile-schemas', '--strict', '/nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/share/gsettings-schemas/guake-3.9.0/glib-2.0/schemas/']' returned non-zero exit status 1.
Loading Gnome schema from: /nix/store/2hc7y4l5h3nk0hy23x7mzi5cblnwz5wz-guake-3.9.0/share/gsettings-schemas/guake-3.9.0/glib-2.0/schemas/
```

Seems like something we should be running as part of the build, right?
