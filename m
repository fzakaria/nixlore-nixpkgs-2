From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace issues
Date: Mon, 08 Jun 2020 13:41:34 +0000
Message-ID: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
citrix_workspace:

- Makes only `wfica`, not other apps from the suite, avalibale on `PATH`
- Manually running other apps (such as `selfservice`) fails due to missing libraries
- Other applications in the suite (e.g. `util/configmgr`) have similar linking issues

**To Reproduce**
Steps to reproduce the behavior:
1. Add `citrix_workspace` via `environment.systemPackages` and `nix-rebuild test`
2. Confirm that `selfservice` from the package is not on the `PATH`
3. Running `selfservice` directly from /nix/store path produces:

```
./selfservice: error while loading shared libraries: libxml2.so.2: cannot open shared object file: No such file or directory
```

4. Try running `./util/configmgr`. It starts, but some actions (e.g. adding the account) fail due to similar linking issues

**Expected behavior**
Other apps from the suite (`selfservice`, `configmgr`) should be able to start.

**Additional context**

*I don't have access to the system right now to paste the below information, but if something is essential, please let me know and I'll try my best to get it into the issue.*

Note that having `wfica` seems like it's not enough in some situations. In my case, the browser doesn't even download the `.ica` file, it launches the Citrix Receiver for Web / HTML5 in another tab. `selfservice` on the other hand launches it as a native desktop app, so for me looks like I need `selfservice` working at the minimum, likely `configmgr` as well and other apps from the suite might be needed underneath.

More details here:

https://discourse.nixos.org/t/broken-dependencies-on-libwebkit2gtk-installing-citrix-workspace-package/6460

The poster in the link above is using version `19.12`, on my end I worked with the latest `20.04`.

The post in the link above has this issue:

```
mrtn@nixtn:/nix/store/3fr3blshvp35pml7ph623ng8045n1ld2-citrix-workspace-19.12.0/opt/citrix-icaclient]$ ./selfservice
./selfservice: error while loading shared libraries: libxml2.so.2: cannot open shared object file: No such file or directory
```

which happens on my end as well. Adding `libxml2` to `environment.systemPackages` and doing what doronbehar suggested [here](https://discourse.nixos.org/t/broken-dependencies-on-libwebkit2gtk-installing-citrix-workspace-package/6460/4), i.e.

```
env LD_LIBRARY_PATH=/nix/store/path/to/libxml2/lib ./selfservice
```

solves the above, but then it complains about `libsoup-2.4.so.2`. The version I have in my /nix/store is 2.6 and I was not sure how to install 2.4 as well.

On my end, this:

```
[mrtn@nixtn:/nix/store/3fr3blshvp35pml7ph623ng8045n1ld2-citrix-workspace-19.12.0/opt/citrix-icaclient]$ ./wfica 
./wfica: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

is not an issue - I'm able to start `wfica` fine.

However I cannot test `wfica` due to not having `.ica` to test with (see above). Since other apps (e.g. `util/configmgr`) are able to start, but break later, I cannot confirm `wfica` is actually fully working.

**Notify maintainers**
@Ma27

**Metadata**

*I don't have access to the system right now to paste the below information, but if something is essential, please let me know and I'll try my best to get it into the issue.*

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89806
