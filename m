From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel_4: bazel rc file is ignored
Date: Wed, 05 May 2021 06:47:52 +0000
Message-ID: <121774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121774
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running bazel_4 this message is printed:
```
WARNING: The following rc files are no longer being read, please transfer their contents or import their path into one of the standard rc files:
/nix/store/469k0cjzhzgfl966iskgv5qwq955ma1s-bazel-rc
```

In addition to being annoying / noise, and confusing to people not familiar with nix or bazel, this means the contents of the file aren't being loaded:
```
startup --server_javabase=/nix/store/8ycymzw7pd4mbyq5ian7pp694cahsy4v-zulu11.43.21-ca-jdk11.0.9

# Can't use 'common'; https://github.com/bazelbuild/bazel/issues/3054
# Most commands inherit from 'build' anyway.
build --distdir=/nix/store/i9l2c97dmma9jsqamz54689qy5i4z3lv-bazel-deps
fetch --distdir=/nix/store/i9l2c97dmma9jsqamz54689qy5i4z3lv-bazel-deps
query --distdir=/nix/store/i9l2c97dmma9jsqamz54689qy5i4z3lv-bazel-deps

build --override_repository=remote_java_tools_darwin=/nix/store/v6685xbrh8b1k19z72cppxh1vbbx39ip-remote_java_tools_darwin
fetch --override_repository=remote_java_tools_darwin=/nix/store/v6685xbrh8b1k19z72cppxh1vbbx39ip-remote_java_tools_darwin
query --override_repository=remote_java_tools_darwin=/nix/store/v6685xbrh8b1k19z72cppxh1vbbx39ip-remote_java_tools_darwin

# Provide a default java toolchain, this will be the same as /nix/store/8ycymzw7pd4mbyq5ian7pp694cahsy4v-zulu11.43.21-ca-jdk11.0.9
build --host_javabase='@local_jdk//:jdk'

# load default location for the system wide configuration
try-import /etc/bazel.bazelrc
```
Some of the lines are required for bazel from nix to execute in a reproducible way.

**To Reproduce**
Run `bazel version` from `bazel_4`.

**Expected behavior**
No such message.

**Notify maintainers**
@mboes 

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(uri): `"darwin, nixpkgs-21.05pre283770.f73da2880a9"`
 - nixpkgs: `/Users/uri/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121774
