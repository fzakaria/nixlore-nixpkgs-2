From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yed file dialogs (open/save) broken since moving to jre14
Date: Tue, 20 Oct 2020 10:57:01 +0000
Message-ID: <101135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101135
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 48978fb8d0696d10e7bba6b3226358a682a2cb91 changed the default jre from jre8 to jre14.

Yed (`pkgs/applications/graphics/yed`) itself seems to work fine for the most part, but crashes when it wants to display a file dialog to open or save a file.

Switching back to jre8 fixes this issue, but doesn't sound like a long-term solution.

console output:
```
amdgpu: os_same_file_description couldn't determine if two DRM fds reference the same file description.
If they do, bad things may happen!
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by com.jidesoft.swing.JideTabbedPane (file:/nix/store/x09mw2j8ji75b86mp0ksqw8z19d233qh-yEd-3.20.1/yed/yed.jar) to field javax.swing.JTabbedPane.visComp
WARNING: Please consider reporting this to the maintainers of com.jidesoft.swing.JideTabbedPane
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release

(java:18567): GLib-GIO-ERROR **: 12:48:04.338: No GSettings schemas are installed on the system
[1]    18567 trace trap (core dumped)  yed
```

The warnings show up right on start, but yed seems to continue just fine. java:18567 appears when I try to open a file.


**To Reproduce**
Steps to reproduce the behavior:
1. run yed
2. try to open a file (file/open)

**Expected behavior**
A dialog to browse the file system should appear

**Additional context**
I'm running almost no desktop environment (i3) which might be related to fancy file dialogs.
However, other java applications like libreoffice work fine (although the look is a bit different).

**Notify maintainers**
@abbradar 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.0, NixOS, 21.03.git.8133b9cb5f7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/home/mathijs/Projects/nixpkgs`

Maintainer information:
```yaml
attribute:
- yed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101135
