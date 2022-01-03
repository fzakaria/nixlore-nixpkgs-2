From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Mon, 03 Jan 2022 00:49:56 +0000
Message-ID: <148006.c1003810013@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1003810013
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -178,7 +178,7 @@ in rec {
           ${p2Director} \
             -destination $out/eclipse \
             -repository '${repository}' \
-            -installIU ${installIU} \
+            -installIU "${installIU}" \
             -tag AddIUs
           cat << EOF >> $out/eclipse/eclipse.ini
           ${jvmArgsText}
```
handles that, and lo and behold, I get a real error now:
```
Installation failed.
Cannot complete the install because one or more required items could not be found.
        Software being installed: Memory Analyzer - Chart 1.9.1.201908260659 (org.eclipse.mat.chart 1.9.1.201908260659)
        Missing requirement: Memory Analyzer - Chart 1.9.1.201908260659 (org.eclipse.mat.chart 1.9.1.201908260659) requires 'osgi.bundle; org.eclipse.birt.chart.engine 2.3.0' but it could not be found
```
This looks like another example of the whole point of this exercise, yes?  If so, I like it!  :)
