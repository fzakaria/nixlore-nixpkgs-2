From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggested Ceph package improvements
Date: Mon, 29 Nov 2021 04:34:42 +0000
Message-ID: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As known from https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-406710370, my company is using our own Ceph derivation instead of the nixpkgs one. After some of my contributions from that link were kindly incorporated by @krav, I'd like to spend some time to further improve the current nixpkgs Ceph package, so that I can switch to using that.

Before I start putting time into it, I'd like to share with other `ceph` package maintainers/contributors the current list of items I'd like to address.

Please let me know if you find anything problematic, or if you can answer some of these easily:

* Maintainers: @adev @ak @johanot @krav @srhb
* Other recent contributors: @poelzi @mweinelt @dotlambda @lukegb @nagy 

List:

* [ ] `mount -t ceph` (kernel mounter) has a problem where it loses its `pkgs.kmod` (it needs `modprobe` on `PATH`)
  * The nix `ceph` package overrides the hardcode of `/sbin/modprobe` to just `mount` [here](https://github.com/NixOS/nixpkgs/blob/47e6b33a616764cfea2ad56c372b50a0d37bcdbc/pkgs/tools/filesystems/ceph/default.nix#L178).
  * But when `mount -t ceph` is invoked with proper `PATH`, it invokes `mount.ceph` without any environment variables, thus losing `PATH` (that happens [here](https://github.com/ceph/ceph/blob/a2f5a3c1dbfa4dce41e25da4f029a8fdb8c8d864/src/common/module.c#L76), calling `system()` [here](https://github.com/ceph/ceph/blob/a2f5a3c1dbfa4dce41e25da4f029a8fdb8c8d864/src/common/module.c#L41)). I suspect this is because `mount` is a SUID program and clears its `PATH` for security, but I couldn't find a reference for that fact. We may need to explain that somewhere, and perhaps make `modprobe` available in general if we want `mount -t ceph` to work, or undo the overriding to call `modprobe` from PATH and put in a full path to `"${pkgs.kmod}/bin/modprobe"` (which will imply more frequent `ceph` package rebuilds).
* [ ] `ceph-fuse` needs to be wrapped with `pkgs.utillinux` because it needs `mount` on `PATH`
* [ ] `ceph-fuse` needs to be wrapped with `pkgs.fuse` because it needs `fusermount` on `PATH`
* [ ] Split dependencies to multiline, so that patches are less likely to merge-conflict
* [ ] `sphinx` should not be a runtime dependency (it currently is due to being bunched up in `ceph-python-env`)
* [ ] Add `ncurses` to `buildInputs`,
  see e.g. https://github.com/ceph/ceph/blob/785edd08a00c359397e69e808350874886c3908c/doc/cephfs/cephfs-top.rst#L8
* [ ] Add more justification comments to `cmakeFlags`
* [ ] Why is `cunit` not in `nativeBuildInputs`? I suspect it should.
* [ ] What's the comment `# ceph 14` for?
* [ ] `(ensureNewerSourcesHook { year = "1980"; })` needs comment
* [ ] `substituteInPlace src/common/module.c` should semantically better be in `postPatch` instead of `preConfigure`
* [ ] `substituteInPlace src/common/module.c` should link to https://github.com/ceph/ceph/pull/20938
* [ ] `"-DWITH_SYSTEMD=OFF"` needs comment
* [ ] `"-DWITH_TESTS=OFF"` needs comment
* [ ] check if these need to be added to Python env, compared to my current derivation (maybe they are no longer necessary in the current ceph version):
  * [ ] requests
  * [ ] jinja2
  * [ ] werkzeug
* [ ] Comment why `export PYTHONPATH` is needed technically in addition to `pythonPath =`.
  Seee https://github.com/NixOS/nixpkgs/pull/78243#discussion_r758027205
* [ ] Add @srhb back to `maintainers`, I think she was accidentally removed in https://github.com/NixOS/nixpkgs/commit/0dea5dff3639a4729fce9ec453c4f69cb59d31a1 because she was in only 1 of the 2 lists that were refactored into a variable.
* [ ] Split up the build into 2 parts: The C++ part (e.g. `ceph-unwrapped`), and a symlinked derivation on top of it that has all the Python wrapping.
  This is so that one can very quickly iterate on Python wrapping, e.g. changing Python dependencies, without a multi-hour-rebuild.
  Check what @krav meant in https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-412799668:
  > couldn't figure out how do debug yours with `nix-shell` on account of the python wrapping
  E.g. what exactly does "debug" refer to here?
* [ ] Fix ceph health functionality not working due to problem with `sudo: exit status: 1`:
    https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-1003227886
    ```
    # ceph device scrape-health-metrics
    # ceph device get-health-metrics TOSHIBA_MG08ACA16TEY_71B0A033FVNG
    {
        "20211231-005226": {
            "dev": "/dev/sdg",
            "error": "smartctl failed",
            "nvme_smart_health_information_add_log_error": "nvme returned an error: sudo: exit status: 1",
            "nvme_smart_health_information_add_log_error_code": -22,
            "nvme_vendor": "toshiba_mg08aca16tey",
            "smartctl_error_code": -22,
            "smartctl_output": "smartctl returned an error (1): stderr:\nsudo: exit status: 1\nstdout:\n"
        }
    }
    ```
* Also linking here the custom NixOS service modules we wrote: https://gist.github.com/nh2/13425a1f18b4c1ce82edb63c10b163c9

Further issuess I found while testing Ceph 16 from `nixos-21.11`:

* [ ] `ceph-volume lvm zap` errors due to lack of `lsblk` (from `util-linux`). It needs to be added to the wrapping.
* [ ] Same for `lvs` (from `lvm2`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147801
