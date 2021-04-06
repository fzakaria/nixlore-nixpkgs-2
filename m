From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywebview: 3.3.1 -> 3.4
Date: Tue, 06 Apr 2021 06:46:34 +0000
Message-ID: <115915.rc607566554@nixpkgs.nixlore.dev>
In-Reply-To: <115915.rc607280287@nixpkgs.nixlore.dev>
References: <115915@nixpkgs.nixlore.dev> <115915.rc607280287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115915#discussion_r607566554
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
> @@ -1,25 +1,53 @@
> [...]
> +
>      pushd tests
> +    substituteInPlace run.sh \
> +      --replace "PYTHONPATH=.." "PYTHONPATH=$PYTHONPATH" \
> +      --replace "pywebviewtest test_js_api.py::test_concurrent ''${PYTEST_OPTIONS}" "# skip flaky test_js_api.py::test_concurrent"
> +
>      patchShebangs run.sh
> +    wrapQtApp run.sh

I don't follow. I just needed to wrap the test runner script so that the QT libraries can be found - else the test runner aborts with:

```
...
python3.8-pywebview> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
python3.8-pywebview> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
python3.8-pywebview> Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
python3.8-pywebview> Fatal Python error: Aborted
...
```

The wrapping of executables using `pywebview` is done in the corresponding derivations (in this case only the `jellyfin-desktop*` executables of the `jellyfin-mpv-shim` are using pywebview). `pywebview` itself has no executables in $out.

Am I missing something?
