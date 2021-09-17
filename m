From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: vivisect not working for python3
Date: Fri, 17 Sep 2021 12:39:50 +0000
Message-ID: <138272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138272
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The vivisect python module is currently disabled for Python 3:

```
  disabled = isPy3k;
```

while the website indicates that the latest version should be fine for Python 3:

```
 As of v1.0.0, vivisect/vdb/vstruct are all python3 compatible.
```
vivisect is a dependency for other packages like flare-floss.

### Additional context
i found that one of the dependencies of vivisect is cxxfilt (another python module). Currently that is in nixpkgs as 0.3.0, even though this is not an official release (the cxxfilt changelog in README.rst mentions it, but the python setup.py scripts and other scripts do not). vivisect has an explicit check for the cxxfilt version number.

### Notify maintainers
@cole-h @grahamc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138272
