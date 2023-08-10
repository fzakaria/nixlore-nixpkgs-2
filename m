From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: QGIS
Date: Thu, 10 Aug 2023 00:24:44 +0000
Message-ID: <248239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248239
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## 🏰Background

The QGIS packages by default are out of date from what is available upstream at https://qgis.org

My name is Tim (@timlinux) and I am a member of the QGIS community.

This issue tries to synthesize all of the learnings and issues I have relating to building the latest derivation on Nixos.

**🗓️ Prior Work:**  The QGIS package (and other important dependant packages like GDAL etc.) are maintained by the [Nixos Geospatial Team](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix#L300) as per [this announcement](https://discourse.nixos.org/t/creating-nix-geospatial-team/23454) - my changes in my fork are just slight tweaks to their work to try to move us closer to having up to date packages on Nixos again.

## 🏃‍♂️My Workflow

🧑‍💻 I am working on a [fork](https://github.com/timlinux/nixpkgs) of the [nixpkgs](https://github.com/NixOS/nixpkgs) repo
🌳 **Branch:** [nixos-unstable](https://github.com/timlinux/nixpkgs/tree/nixos-unstable)
📦️**Package Path:** [pkgs/applications/gis/qgis](https://github.com/timlinux/nixpkgs/tree/nixos-unstable/pkgs/applications/gis/qgis)
👷**Building:** In the top level ``nixpkgs``git repo folder by doing: ``nix build .#qgis``
**🏗️ Changes:** The recipe contains two derivations (qgis and qgis.ltr). Since QGIS 3.28 the patching process has diverged a little, so I tweaked the patches appropriate to these versions and their dependencies.

🗃️ **Files provided:**

### **Entry Points**
- **default.nix** - entry point for builds - delegates to unwrapped (latest QGIS, currently 3.32.x with my edits)
- **ltr.nix** - alternative entry point, delegates to unwrapped-ltr (currently ltr is QGIS 3.28.x version unchanged as received from upstream)

### **Patches**
- **fix-qsci.patch** - currently only used by non-ltr build, changes the QtApplication platform used to build QScintilla syntax completion helpers in QGIS. ⚠️This is **currently the cause** of build failures for latest builds (see below for details).
- **set-pyqt-package-dirs.patch** - this patches some paths for cmake pyqt5 build configs. Changes are specific to the dependency versions used by LTR.
- **set-pyqt-package-dirs-ltr.patch** - this patches some paths for cmake pyqt5 build configs. Changes are specific to the dependency versions used by LTR.

### **Derivations**
- **unwrapped-ltr.nix** - actual build definition for the LTR version of QGIS (currently working AFAIK)
- **unwrapped.nix** - actual build definition for the latest version of QGIS (currently fails, see below)

## ⛔️ **Build Errors**

When running ``nix build .#qgis``  with my updated patches, we get the following error:
```
error: builder for '/nix/store/g6swjwrfhz2vyc3bf9kkc76bkws09iz4-qgis-unwrapped-3.32.1.drv' failed with exit code 1;
       last 10 log lines:
       > [9821/9833] Generating ui_DlgAddGeometryColumn.py
       > [9822/9833] Generating ui_DlgCreateIndex.py
       > [9823/9833] Generating ui_qgsplugininstallerpluginerrorbase.py
       > [9824/9833] Generating ui_qgsplugininstallerfetchingbase.py
       > [9825/9833] Generating ui_DlgCreateTable.py
       > [9826/9833] Generating ui_DlgTableProperties.py
       > [9827/9833] Generating ui_DlgVersioning.py
       > [9828/9833] Generating ui_DlgImportVector.py
       > [9829/9833] Generating ui_console_settings.py
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/g6swjwrfhz2vyc3bf9kkc76bkws09iz4-qgis-unwrapped-3.32.1.drv'.
error: 1 dependencies of derivation '/nix/store/qc48nv3k3rjq4rsn2q62jg11cvff6j3k-qgis-3.32.1.drv' failed to build
```
## **🥼Diagnosis**

I have spent a lot of time trying to figure out what is causing the issue. From this poking around, I understand the cause, as explained below, what needs to be done to fix it, but **not how to fix it**:

### 🧨 **The cause**

#### CMakeLists.txt

The cause of the issue is this line in the python CMakeLists.txt here:
https://github.com/qgis/QGIS/blob/master/python/CMakeLists.txt#L367
```
COMMAND ${_python} "${APIS_SRC_DIR}/generate_console_pap.py" -platform offscreen "${QGIS_PYTHON_PAP_FILE}" "${APIS_SRC_DIR}" "${APIS_OUT_DIR}"
```
- In particular the flag `-platform offscreen`
- This flag was previously not used https://github.com/qgis/QGIS/blame/c5e915740d1b7ed8c9f1957e5cd81dfa4c26a21c/python/CMakeLists.txt#L342
- Since the LTR version is based off code prior to the introduction of this flag, it is not affected by this issue
- The actual changeset introducing this flag is here https://github.com/qgis/QGIS/commit/19d7edcfedd492b3489260aaf8febe78fcb882e5

#### generate_console_pap.py

- Again, this file was changed on 25 Jan 2023 to introduce QApplication as part of its logic
- https://github.com/qgis/QGIS/blame/master/python/qsci_apis/generate_console_pap.py#L26

###  👩‍🏫 **Explanation:**

- The reason this flag exists is that the python utility that generates the QScintilla syntax files is a child of Qt5's QApplication base class.
- Normally QApplications would be launched in a graphical context.
- Passing the `offscreen` flag indicates to QApplication that it should use the offscreen platform plugin
- **Nixos seems not to install the offscreen plugin with the Qt libraries it provisions. <- I believe this is the root cause of the issue.**

### 👩‍⚖️ **Fix Attempts**

#### With reverting to not using the -platform flag at all (as per LTR)
```
 [9808/9833] Generating pap file for console auto-completion
FAILED: python/qsci_apis/PyQGIS.pap /build/source/build/python/qsci_apis/PyQGIS.pap 
cd /build/source/build && /nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/bin/python3.10 /build/source/python/qsci_apis/generate_console_pap.py /bu>
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
[9809/9833] Generating ui_qgsplugininstallerfetchingbase.py
[9810/9833] Generating ui_DlgSqlWindow.py
[9811/9833] Generating ui_qgsplugininstallerpluginerrorbase.py
[9812/9833] Generating ui_console_compile_apis.py
[9813/9833] Generating ui_DlgAddGeometryColumn.py
```
- I believe this fails in latest (as opposed to QGIS LTR) because of the changes that were made in the generate_console_pap script
- "Could not find the Qt platform plugin "xcb"" - this message is because the fallback platform is xcb when none is specified

#### When attempting to use one of the listed Qt platform plugins
```
-- Check for working CXX compiler: /nix/store/ygi2qf01dyx5015lqlqshrdh9gqijkxa-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
...skipping...
Failed to create wl_display (No such file or directory)
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
[9809/9833] Generating ui_qgsplugindependenciesdialogbase.py
[9810/9833] Generating ui_DlgQueryBuilder.py
[9811/9833] Generating ui_DlgCancelTaskQuery.py
[9812/9833] Generating ui_DlgExportVector.py
```
It should be noted that my Nixos desktop is running on X11

#### Attempting to switch over to Gnome on Wayland with ``-platform wayland`` fails

Curious if compiling under wayland would make any difference, I changed my Nixos config to run under wayland. It still fails:
```
[9808/9833] Generating pap file for console auto-completion
FAILED: python/qsci_apis/PyQGIS.pap /build/source/build/python/qsci_apis/PyQGIS.pap 
cd /build/source/build && /nix/store/2c7sgx69p6mmp76cvmi5j6c72dj76jj8-python3-3.10.12/bin/python3.10 /build/source/python/qsci_apis/generate_console_pap.py -platform wayland /build/source/build/python/qsci_apis/P>
error: XDG_RUNTIME_DIR is invalid or not set in the environment.
Failed to create wl_display (No such file or directory)
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx.
[9809/9833] Generating ui_DlgExportVector.py
[9810/9833] Generating ui_qgsplugininstallerfetchingbase.py
[9811/9833] Generating ui_DlgCancelTaskQuery.py
[9812/9833] Generating ui_DlgDbError.py
[9813/9833] Generating ui_console_settings.py
[9814/9833] Generating ui_qgsplugininstallerinstallingbase

```
## Existing attempts to fix
- I have done a lot of googling around trying to see if someone has a solution to the issue.
- Also worth noting are the absence of prior QGIS related issues in the nixpkgs repo that relate to this. [[See QGIS related issues here](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+QGIS)](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+QGIS).
- Similarly, I have reviewed the PR queue on nixpkgs for related issues. The closest one is [[#224805](https://github.com/NixOS/nixpkgs/pull/224805)](https://github.com/NixOS/nixpkgs/pull/224805). [[See the QGIS related PRs here.](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+QGIS)](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+QGIS)

## Fixing the issue

I should have mentioned at the start of this ticket, I am a new Nixos user, so apologies for any misused terms etc. That status also means I don't have insight into how to configure the build process to ensure that the offscreen Qt QApplication plugin is available to QGIS, but I am pretty sure if this can be resolved (either e.g. as a flag to the build process or as an upstream fix to the Qt5 packaging), QGIS builds will work again.

Once we resolve this, I will make a PR and try to get QGIS building an up to date version again.

### Notify maintainers

@imincik
@sikmir
@nh2
@willcohen

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
-
   nix-shell -p nix-info --run "nix-info -m"  
	- system: `"x86_64-linux"`
	- host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11pre512200.41c760571839`
	- multi-user?: `yes`
	- sandbox: `yes`
	- version: `nix-env (Nix) 2.15.1`
	- channels(timlinux): `"nixos-unstable"`
	- channels(root): `"nixos"`
	- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248239
