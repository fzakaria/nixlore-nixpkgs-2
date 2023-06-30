From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.meson-python: 0.12.1 -> 0.13.2, python311Packages.python-rtmidi: 1.4.9 -> 1.5.4, ledfx: 2.0.67 -> 2.0.69
Date: Fri, 30 Jun 2023 23:39:29 +0000
Message-ID: <240791.r1507974359@nixpkgs.nixlore.dev>
In-Reply-To: <240791@nixpkgs.nixlore.dev>
References: <240791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240791#pullrequestreview-1507974359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The meson-python update seems to be necessary

```
python-rtmidi> WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
python-rtmidi> Processing /build/python_rtmidi-1.5.4
python-rtmidi>   Running command Preparing metadata (pyproject.toml)
python-rtmidi>   meson-python: error: Unknown configuration key "tool.meson-python.args.dist"
python-rtmidi>   error: subprocess-exited-with-error
python-rtmidi>
python-rtmidi>   × Preparing metadata (pyproject.toml) did not run successfully.
python-rtmidi>   │ exit code: 1
python-rtmidi>   ╰─> See above for output.
python-rtmidi>
python-rtmidi>   note: This error originates from a subprocess, and is likely not a problem with pip.
python-rtmidi>   full command: /nix/store/lwzzgbnj41d657lpxczk6l5f7d5zcnj1-python3-3.10.11/bin/python3.10 /nix/store/rdchpzmsc5z3p55c51k9p2n2xfj5xcd1-python3.10-pip-23.0.1/lib/python3.10/site-packages/pip/_vendor/pyproject_hooks/_in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmpg3uzk5eg
python-rtmidi>   cwd: /build/python_rtmidi-1.5.4
python-rtmidi>   Preparing metadata (pyproject.toml) ... error
python-rtmidi> error: metadata-generation-failed
python-rtmidi>
python-rtmidi> × Encountered error while generating package metadata.
python-rtmidi> ╰─> See above for output.
python-rtmidi>
python-rtmidi> note: This is an issue with the package mentioned above, not pip.
python-rtmidi> hint: See above for details.
```

I think we should target staging here and we need to take a look why darwin fails to build.
