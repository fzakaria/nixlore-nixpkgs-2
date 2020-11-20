From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find libffmpeg.so
Date: Fri, 20 Nov 2020 03:05:06 +0000
Message-ID: <104340.c730815509@nixpkgs.nixlore.dev>
In-Reply-To: <104340@nixpkgs.nixlore.dev>
References: <104340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104340#issuecomment-730815509
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the problem. I'm not sure if it's the right solution, though:
```diff
diff --git a/discord-base.nix b/discord-base.nix
index 5aa9db7..66a5c3d 100644
--- a/discord-base.nix
+++ b/discord-base.nix
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
     wrapProgram $out/opt/${binaryName}/${binaryName} \
         "''${gappsWrapperArgs[@]}" \
         --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-        --prefix LD_LIBRARY_PATH : ${libPath}
+        --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName}
 
     ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
     ln -s $out/opt/${binaryName}/discord.png $out/share/pixmaps/${pname}.png
```
