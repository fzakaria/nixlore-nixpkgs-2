From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.libglvnd: fails to build. libtool func__fatal_error command not found
Date: Tue, 01 Feb 2022 10:02:24 +0000
Message-ID: <157665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157665
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
1.  `pkgsStatic.libglvnd` fails to build
2.  Partial log:
    ```
    Making all in OpenGL
    make[3]: Entering directory '/build/source/src/OpenGL'
      CC       libopengl_main_la-libopengl.lo
      CCLD     libopengl_main.la
    x86_64-unknown-linux-musl-ar: `u' modifier ignored since `D' is the default (see `U')
      CCLD     libOpenGL.la
    ../../libtool: line 2625: func__fatal_error: command not found
    ```
    where `func__fatal_error` should be a typo of `func_fatal_error`, which will show extra information about the error before exit.
3.  Partial content of the generated `libtool` inside the build directory kept (starting from line 2631):
    ```sh
    # func_config
    # -----------
    # Display the configuration for all the tags in this script.
    func_config ()
    {
        re_begincf='^# ### BEGIN LIBTOOL'
        re_endcf='^# ### END LIBTOOL'

        # Default configuration.
        $SED "1,/$re_begincf CONFIG/d;/$re_endcf CONFIG/,\$d" < "$progpath"

        # Now print the configurations for the tags.
        for tagname in $taglist; do
          $SED -n "/$re_begincf TAG CONFIG: $tagname\$/,/$re_endcf TAG CONFIG: $tagname\$/p" < "$progpath"
        done

        exit $?
    }
    ```
### Steps To Reproduce
Steps to reproduce the behavior:
1.  On the NixOS/nixpkgs source tree
2.  Switch to commit 78e2ef7e3dab7778d823977129e8f8902020ffe6
3.  Run `nix-build -A pkgsStatic.libglvnd`
4.  See error
5.  Run `nix log .#pkgsStatic.libglvnd` to see the log for flake-based Nix.

### Expected behavior

1.  The typo in the auto-generated `libtool` be fixed, so that error message can appear.
2.  The build succeed.

### Screenshots

![Screenshot_20220201_175441](https://user-images.githubusercontent.com/44064051/151947541-aace8de8-ad11-4cb0-bcbf-5f8fb91119a2.png)

### Additional context

The auto-generated file `libtool`:
[libtool](https://github.com/NixOS/nixpkgs/files/7977466/libtool.txt)

### Notify maintainers

@primeos

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.73, NixOS, 21.05.20211019.8fe3b97 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157665
