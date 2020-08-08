From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/redmine mercurial integration is broken
Date: Sat, 08 Aug 2020 17:14:52 +0000
Message-ID: <94949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94949
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Browsing a hg (mercurial) repository in a redmine project does not work. No repo functionality works when hg is used.

**To Reproduce**
Steps to reproduce the behavior:
1. Make use of the redmine module
2. Add a local hg repo to which redmine has access.
3. In redmine, go to the project settings page and add the local hg repo
4. Click the added repo name, or click on the "repository" tab of the project

Now you get to see a 404 page.

**Expected behavior**
Normally you should be able to browse the repository.

**Logs**
This issue happens both in the current nixos release and in the unstable, but with different errors:
_In release 20.03_
```
Aug 08 18:07:33 nixos bundle[871]: *** failed to import extension redminehelper from /nix/store/c2za42x86iqk8wrxphl4pc2rkb5kbwxq-redmine-4.1.1/share/redmine/lib/redmine/scm/adapters/mercurial/redminehelper.py: unicode 'rhannotate' found in cmdtable
Aug 08 18:07:33 nixos bundle[871]: *** (use b'' to make it byte string)
Aug 08 18:07:33 nixos bundle[871]: hg: unknown command 'rhsummary'
Aug 08 18:07:33 nixos bundle[871]: (did you mean summary?)
```
_In unstable_
```
Aug 08 18:30:38 nixos bundle[1133]: *** failed to import extension redminehelper from /nix/store/3sdqxliq5qd15wfzyiclqs5ax1b6ggnc-redmine-4.1.1/share/redmine/lib/redmine/scm/adapters/mercurial/redminehelper.py: module 'cgi' has no attribute 'escape'
Aug 08 18:30:38 nixos bundle[1133]: hg: unknown command 'rhsummary'
Aug 08 18:30:38 nixos bundle[1133]: (did you mean summary?)
```

**Additional context**
The python hg script that is shipped with redmine (redminehelper.py) seems to be incompatible with the python version is being used when it is called.
Possible related upstream bug: https://www.redmine.org/issues/33784

**Notify maintainers**
@aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94949
