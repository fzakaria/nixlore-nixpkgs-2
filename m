From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains: update IDEs to latest release
Date: Wed, 07 Dec 2022 03:58:14 +0000
Message-ID: <201931.c1340339310@nixpkgs.nixlore.dev>
In-Reply-To: <201931@nixpkgs.nixlore.dev>
References: <201931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201931#issuecomment-1340339310
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dritter It was unable to find `Gateway.app`. this diff makes it able to find it:
```
diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
index f771894f533..61fb71aa3ea 100644
--- a/pkgs/applications/editors/jetbrains/darwin.nix
+++ b/pkgs/applications/editors/jetbrains/darwin.nix
@@ -23,7 +23,7 @@ in
       runHook preInstall
       APP_DIR="$out/Applications/${product}.app"
       mkdir -p "$APP_DIR"
-      cp -Tr "${product}.app" "$APP_DIR"
+      find . -name "${product}.app" -exec cp -Tr {} "$APP_DIR" \;
       mkdir -p "$out/bin"
       cat << EOF > "$out/bin/${loname}"
       open -na '$APP_DIR' --args "\$@"
       ```
I wasn't able to run it though:
```
qbit@plq[130]:~/src/nixpkgs(nixpkgs-review/1)% open result/Applications/Gateway.app 
The application cannot be opened for an unexpected reason, error=Error Domain=NSOSStatusErrorDomain Code=-10827 "kLSNoExecutableErr: The executable is missing" UserInfo={_LSLine=4101, _LSFunction=_LSOpenStuffCallLocal}
qbit@plq[1]:~/src/nixpkgs(nixpkgs-review/1)% 
```
