From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 98 uses incorrect wmclass
Date: Mon, 21 Mar 2022 14:01:45 +0000
Message-ID: <165107.c1073935431@nixpkgs.nixlore.dev>
In-Reply-To: <165107@nixpkgs.nixlore.dev>
References: <165107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165107#issuecomment-1073935431
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
@depends("MOZ_APP_REMOTINGNAME", moz_app_name, update_channel)
def moz_app_remotingname(value, moz_app_name, update_channel):
    if value:
        return value[0]
    if update_channel == "release":
        return moz_app_name
    return moz_app_name + "-" + update_channel
```

Seems to be a result of this function, that we're now ending up with `firefox-default` because we're not using the release update channel.

I'm wondering if reusing the `binaryName` would be alright, or if we need to introduce another variable.

```patch
diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 12772c1cfb9..7b5e216262c 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -226,6 +226,7 @@ buildStdenv.mkDerivation ({
     # this will run autoconf
     configureScript="$(realpath ./mach) configure"
     export MOZBUILD_STATE_PATH=$(pwd)/mozbuild
+    export MOZ_APP_REMOTINGNAME=${binaryName}
 
   '' + (lib.optionalString (lib.versionAtLeast version "95.0") ''
     # RBox WASM Sandboxing
```
