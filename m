From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix NIX_* environment propagations to scons
Date: Fri, 17 Feb 2023 22:16:32 +0000
Message-ID: <213030.c1435337984@nixpkgs.nixlore.dev>
In-Reply-To: <213030@nixpkgs.nixlore.dev>
References: <213030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213030#issuecomment-1435337984
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crucial detail of this patch is:

```diff
-env_base = Environment(tools=custom_tools)
+env_base = Environment(ENV = os.environ, tools=custom_tools)
```
(or `ENV = os.environ`). it's goal is not to strip any of the variables. Before this change it was stripping all the variables.

> In current nixpkgs, I think Godot will probably build successfully without this patch in most environments

I'm not sure I agree. Doesn't `godot` already have to use other means to recover from excessive environment filtering? Like this one:

```diff
$ cat pkg_config_additions.patch
diff --git a/platform/x11/detect.py b/platform/x11/detect.py
index 98c9ddb..0cc2bff 100644
--- a/platform/x11/detect.py
+++ b/platform/x11/detect.py
@@ -255,6 +255,10 @@ def configure(env):
     env.ParseConfig("pkg-config xrender --cflags --libs")
     env.ParseConfig("pkg-config xi --cflags --libs")

+    env.ParseConfig("pkg-config xfixes --cflags --libs")
+    env.ParseConfig("pkg-config glu --cflags --libs")
+    env.ParseConfig("pkg-config zlib --cflags --libs")
```

Looks like an upstream configuration just does not work here.

> but the default behaviour here breaks hermeticity, so it will depend on the host system and the presence/absence of sandboxing. This is masked by the behaviour of cc-wrapper in environments with NIX_ENFORCE_PURITY set, which will quietly strip some impure paths from the link stage of the build — but will not fix any other impurities the use of global paths may introduce into the build up to that point.

I am not sure if full environment filtering is the correct fix for hermeticity problems. It's not a `SCons`-specific problem. Or is it?

In my view the correct fix would be to fix the build system and package configure phase to prefer explicitly passed in lookup paths first and explicitly disable features that could leak in non-hermetic lookup paths. That way the non-hermetic paths even if present would not take practical part in the lookup.

On top of that environment filtering certainly drops `$NIX_*` variables that `{cc,ld}-wrapper` expect to receive. I personally find it very concerning.

If you still think this patch is wrong then feel free to drop it. `godot` will probably break again when I (or someone else) try another attempt at removing default include paths from `nixpkgs`'s `gcc`.
