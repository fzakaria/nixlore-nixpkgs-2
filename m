From: "Evan Petousis" <evan@petousis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ifakelocation: init at 2022-06-15
Date: Mon, 01 Aug 2022 07:48:19 +0000
Message-ID: <184490.patch.df2c0adf9651@nixpkgs.nixlore.dev>
In-Reply-To: <184490@nixpkgs.nixlore.dev>
References: <184490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184490/commits/df2c0adf9651dfee114763227f24228834e6d845
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ifakelocation/default.nix | 48 +++++++++++++++++++++++
 pkgs/tools/misc/ifakelocation/deps.nix    | 35 +++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 pkgs/tools/misc/ifakelocation/default.nix
 create mode 100644 pkgs/tools/misc/ifakelocation/deps.nix

diff --git a/pkgs/tools/misc/ifakelocation/default.nix b/pkgs/tools/misc/ifakelocation/default.nix
new file mode 100644
index 000000000000..6c5ab02d0ef3
--- /dev/null
+++ b/pkgs/tools/misc/ifakelocation/default.nix
@@ -0,0 +1,48 @@
+{ lib, buildDotnetModule, dotnetCorePackages, ffmpeg, fetchFromGitHub, stdenv }:
+
+let
+  os = if stdenv.isDarwin then "osx" else "linux";
+  arch =
+    with stdenv.hostPlatform;
+    if isx86_32 then "x86"
+    else if isx86_64 then "x64"
+    else if isAarch32 then "arm"
+    else if isAarch64 then "arm64"
+    else "unknown";
+  musl = lib.optionalString stdenv.hostPlatform.isMusl "musl-";
+  # https://docs.microsoft.com/en-us/dotnet/core/rid-catalog#using-rids
+  runtimeId = "${os}-${musl}${arch}";
+in
+buildDotnetModule rec {
+  pname = "ifakelocation";
+  version = "2022-06-15";
+
+  src = fetchFromGitHub {
+    owner = "master131";
+    repo = "iFakeLocation";
+    rev = "22f52165da346025a269a1cecd9c9b3c42502ba7";
+    sha256 = "Amne4+tJy+rvmNYj1eiOX96kMbyVgdoLwfNYEiGz720=";
+  };
+
+  projectFile = "iFakeLocation/iFakeLocation.csproj";
+  nugetDeps = ./deps.nix;
+
+  # Make sure we're only building and publishing for .NET 6.0 - any less is unsupported on osx-arm64.
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-runtime = dotnetCorePackages.runtime_6_0;
+  dotnetBuildFlags = [ "--framework=net6.0" ];
+  dotnetInstallFlags = [ "--framework=net6.0" ];
+
+  dotnetFlags = [ "--runtime=${runtimeId}" ];
+
+  executables = [ "iFakeLocation" ];
+
+  meta = with lib; {
+    description = "Simulates locations on iOS devices.";
+    mainProgram = "iFakeLocation";
+    homepage = "https://github.com/master131/iFakeLocation";
+    license = licenses.mit;
+    maintainers = with maintainers; [ epetousis ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/tools/misc/ifakelocation/deps.nix b/pkgs/tools/misc/ifakelocation/deps.nix
new file mode 100644
index 000000000000..521d3a26dcab
--- /dev/null
+++ b/pkgs/tools/misc/ifakelocation/deps.nix
@@ -0,0 +1,35 @@
+{ fetchNuGet }: [
+  # linux-x64 deps
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.linux-x64"; version = "5.0.17"; sha256 = "066fwdlssbv556zd9w1x87x1j8j4kafj9rxyy0692bssdb4gcyc8"; })
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.linux-x64"; version = "6.0.6"; sha256 = "0ndah9cqkgswhi60wrnni10j1d2hdg8jljij83lk1wbfqbng86jm"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.linux-x64"; version = "5.0.17"; sha256 = "1lc2jhr4ikffi5ylyf8f6ya6k0hdj0wp1l0017grrwd4m5ajj4vv"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.linux-x64"; version = "6.0.6"; sha256 = "0hvawclkpp6srhbdl0b1ma2xsvf6yy8k8s1fp4by249qzpy26w7l"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.linux-x64"; version = "5.0.17"; sha256 = "0jgcfs3jc98jfyaaamssznckbpnaygplk8pjsp6dswpansz5bnnq"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.linux-x64"; version = "6.0.6"; sha256 = "0fjbjh7yxqc9h47ix37y963xi9f9y99jvl26cw3x3kvjlb8x0bgj"; })
+  # osx-x64 deps
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.osx-x64"; version = "5.0.17"; sha256 = "1qvvqf8mmzzc7a7fhx324dprnbxhknr3qxspb2xhsn3yyg44xn2d"; })
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.osx-x64"; version = "6.0.6"; sha256 = "0i00xs472gpxbrwx593z520sp8nv3lmqi8z3zrj9cshqckq8knnx"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.osx-x64"; version = "5.0.17"; sha256 = "02g5w41ivrw3n6cy3l3ixhcl8bw1fsv4bzs2m34k9h5fqmliaf3c"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.osx-x64"; version = "6.0.6"; sha256 = "12b6ya9q5wszfq6yp38lpan8zws95gbp1vs9pydk3v82gai336r3"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.osx-x64"; version = "5.0.17"; sha256 = "1ph5kx18syinp8bpzw80bgq3njl65gwzws727xcmxnysgm7snmjp"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.osx-x64"; version = "6.0.6"; sha256 = "0l15md6rzr2dvwvnk8xj1qz1dcjcbmp0aglnflrj8av60g5r1kwd"; })
+  # linux-arm64 deps
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64"; version = "5.0.17"; sha256 = "183xgqzlwd5lhacxdwcjl8vcq7r7xypv0hddps9k32mmmwf83d8h"; })
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64"; version = "6.0.6"; sha256 = "1z50gqg0jimk98yd0zr2vxn087h3h1qn08fdcqbaxfgpcw30yi87"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.linux-arm64"; version = "5.0.17"; sha256 = "07v7vyqm556xr1ypkazfp6gh6drgf20zkwbhkpja8bwdcr6lphbb"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.linux-arm64"; version = "6.0.6"; sha256 = "0hlxq0k60ras0wj7d7q94dxd8nzjcry0kixxs6z1hyrbm4q0y3ls"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.linux-arm64"; version = "5.0.17"; sha256 = "16whaq82pj6fqa0vam3a0va9ly843aa1z12hza040vn6252kk9fq"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.linux-arm64"; version = "6.0.6"; sha256 = "117rz4gm7ihns5jlc2x05h7kdcgrl0ic4v67dzfbbr9kpra1bmcw"; })
+  # osx-arm64 deps
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Runtime.osx-arm64"; version = "6.0.6"; sha256 = "1qp64z6m7sr5ln3sa5b39vj73yd52zs7asqlsws3a9jpisns6vds"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.osx-arm64"; version = "6.0.6"; sha256 = "04i4d7zhw7cqhfl84p93hpib8lhvkhmprip1li64sq5zrs36dxpx"; })
+  # Common
+  (fetchNuGet { pname = "iMobileDevice-net"; version = "1.2.77"; sha256 = "0qk2pb1gr31p6qxym7vwskxxkib7yvd26hbxslx2kspk0acfw4l2"; })
+  (fetchNuGet { pname = "Microsoft.AspNetCore.App.Ref"; version = "5.0.0"; sha256 = "0d7sjr89zwq0wxirf8la05hfalv9nhvlczg1c7a508k8aw79jvfg"; })
+  (fetchNuGet { pname = "Microsoft.NETCore.App.Ref"; version = "5.0.0"; sha256 = "1p62khf9zk23lh91lvz7plv3g1nzmm3b5szqrcm6mb8w3sjk03wi"; })
+  (fetchNuGet { pname = "Microsoft.NETFramework.ReferenceAssemblies"; version = "1.0.2"; sha256 = "0i42rn8xmvhn08799manpym06kpw89qy9080myyy2ngy565pqh0a"; })
+  (fetchNuGet { pname = "Microsoft.NETFramework.ReferenceAssemblies.net45"; version = "1.0.2"; sha256 = "0xq7npxd181l6ndi3ybyxi6k1qhj45cikazvyay797s94ygx405l"; })
+  (fetchNuGet { pname = "MimeTypes"; version = "2.2.1"; sha256 = "1mf4pkc82b32nn4qba1m9044sa96cvbx08ghhpnq281hp04a330z"; })
+  (fetchNuGet { pname = "Newtonsoft.Json"; version = "13.0.1"; sha256 = "0fijg0w6iwap8gvzyjnndds0q4b8anwxxvik7y8vgq97dram4srb"; })
+  (fetchNuGet { pname = "SharpZipLib"; version = "1.3.3"; sha256 = "1gij11wfj1mqm10631cjpnhzw882bnzx699jzwhdqakxm1610q8x"; })
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c21526bfcc15..2ce4f7ca1f21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7476,6 +7476,8 @@ with pkgs;
 
   idle3tools = callPackage ../tools/system/idle3tools { };
 
+  ifakelocation = callPackage ../tools/misc/ifakelocation { };
+
   ifcopenshell = with python3Packages; toPythonApplication ifcopenshell;
 
   iftop = callPackage ../tools/networking/iftop { };
