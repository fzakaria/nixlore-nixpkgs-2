From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk fails to build on both hydra (out of disk) and locally (OOM)
Date: Thu, 20 May 2021 12:12:46 +0000
Message-ID: <123800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123800
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/143392902#tabs-summary is the hydra failure. When building locally on a machine with 32G of memory, the build also fails, but this time with out of memory errors:

```
[1972/4925] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/platform/graphics/gstreamer/TextSinkGStreamer.cpp.o^M[1973/4925] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/page/UserMessageHa>
FAILED: Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource-3a52ce78-26.cpp.o 
/nix/store/jabh25wi8r7v2gpkfyhvm9jaxpzgw73x-gcc-wrapper-10.3.0/bin/g++ -DBUILDING_GTK__=1 -DBUILDING_WEBKIT -DBUILDING_WITH_CMAKE=1 -DBUILDING_WebCore -DBWRAP_EXECUTABLE=\"/nix/store/08cvvl4ga833svkhlmk83ywji9j8qj>
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
[2288/4925] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/unified-sources/UnifiedSource-3a52ce78-96.cpp.o^M[2289/4925] Building CXX object Source/WebCore/CMakeFiles/WebCo>
ninja: build stopped: subcommand failed.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Build webkitgtk at https://github.com/NixOS/nixpkgs/commit/62b840ba3fb462c159bc4226bec4288e1064a853

**Expected behavior**
Build succeeds on hydra and locally without extraorbitant resource requirements.

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**
@worldofpeace @hedning @jtojnar @dasj19

**Metadata**
Channel at https://github.com/NixOS/nixpkgs/commit/62b840ba3fb462c159bc4226bec4288e1064a853

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome.webkitgtk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123800
