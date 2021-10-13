From: "luis-caldas" <luis-caldas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium initial_preferences is not read
Date: Wed, 13 Oct 2021 13:42:19 +0000
Message-ID: <138570.c942321395@nixpkgs.nixlore.dev>
In-Reply-To: <138570@nixpkgs.nixlore.dev>
References: <138570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138570#issuecomment-942321395
X-GitHub-Login: luis-caldas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that wrapping would actually work, as chromium looks for its binary path using `/proc/self/exe` (as seen at https://chromium.googlesource.com/chromium/src/+/refs/heads/main/base/base_paths_posix.cc). I also don't think that chromium looks for any other paths.

A patch on the other hand would be nice, like the one that debian uses (https://sources.debian.org/patches/chromium/93.0.4577.82-1/debianization/master-preferences.patch/), or something with a simpler path like: 
```
--- a/chrome/browser/first_run/first_run_internal_linux.cc
+++ b/chrome/browser/first_run/first_run_internal_linux.cc
@@ -19,16 +19,7 @@ bool IsOrganicFirstRun() {
 }

 base::FilePath InitialPrefsPath() {
-  // The standard location of the initial prefs is next to the chrome binary.
-  base::FilePath initial_prefs;
-  if (!base::PathService::Get(base::DIR_EXE, &initial_prefs))
-    return base::FilePath();
-
-  base::FilePath new_path = initial_prefs.AppendASCII(installer::kInitialPrefs);
-  if (base::PathIsReadable(new_path))
-    return new_path;
-
-  return initial_prefs.AppendASCII(installer::kLegacyInitialPrefs);
+  return base::FilePath("/etc/chromium");
 }

 }  // namespace internal
```

With this new patch the chromium options theoretically could be expanded using the `initial_preferences` file, something similar to what the `programs.chromium.extraOpts` option does.

Some more information on the file: https://support.google.com/chrome/a/answer/187948
