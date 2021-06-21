From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: add 21.04.0.11
Date: Mon, 21 Jun 2021 09:33:52 +0000
Message-ID: <127254.c864886527@nixpkgs.nixlore.dev>
In-Reply-To: <127254@nixpkgs.nixlore.dev>
References: <127254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127254#issuecomment-864886527
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have some relation to that.

`wfica -help` still lists `-icaroot` (with one dash) as a supported option, but triggers the above error, when it gets executed during application launch. The command line (using `pstree`) looks like this: 
`/nix/store/jcl1zxf86s7s65p7jxmcc86ghcys4shb-citrix-workspace-21.4.0.11/opt/citrix-icaclient/wfica -icaroot /nix/store/jcl1zxf86s7s65p7jxmcc86ghcys4shb-citrix-workspace-21.4.0.11/opt/citrix-icaclient -IcaSessionAddr 043bf961-6744-
465b-b1c8-b7644d6cadd9`
When i run this command manually from my shell, it just does nothing - probably because that IcaSessionAddr value isn't valid anymore and citrix does a load of DBus / IPC magic. If run without the `-IcaSessionAddr` argument it "only" complains about no ICA file being given / it being "corrupt". If then the `-icaroot` option is changed to sth. invalid like `-icarooot`, it complains about the option being invalid (like in my screenshots above).
So in conclusion: I don't really understand, what happens inside there :disappointed: 

Anyways i can get rid of the problem by removing the `-icaroot` option in 21.04:
```
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 506f129d359..f93a323829a 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -118,10 +118,12 @@ stdenv.mkDerivation rec {
   installPhase = let
     icaFlag = program:
       if (builtins.match "selfservice(.*)" program) != null then "--icaroot"
+      # wfica from 21.04 on doesn't like the -icaroot option despite listing it in its -help output
+      else if (lib.versionAtLeast version "21.04" && builtins.match "wfica(.*)" program != null) then null
       else "-icaroot";
     wrap = program: ''
       wrapProgram $out/opt/citrix-icaclient/${program} \
-        --add-flags "${icaFlag program} $ICAInstDir" \
+        ${lib.optionalString (icaFlag program != null) ''--add-flags "${icaFlag program} $ICAInstDir"''} \
         --set ICAROOT "$ICAInstDir" \
         --prefix LD_LIBRARY_PATH : "$ICAInstDir:$ICAInstDir/lib" \
         --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
```

On my machine it works™
But i'm unsure, whether this is the best option, when the problem could not be reproduced by anyone else yet *and* the option wasn't officially removed.
