From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] cohomcalg: init at 0.32
Date: Sun, 27 Aug 2023 17:10:36 +0000
Message-ID: <251814.patch.72a0dae512be@nixpkgs.nixlore.dev>
In-Reply-To: <251814@nixpkgs.nixlore.dev>
References: <251814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251814/commits/72a0dae512be99735c172647b34bf6b0055fa0c7
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cohomcalg/makefile.patch | 36 ++++++++++++++++++++++++
 pkgs/by-name/co/cohomcalg/package.nix    | 34 ++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/co/cohomcalg/makefile.patch
 create mode 100644 pkgs/by-name/co/cohomcalg/package.nix

diff --git a/pkgs/by-name/co/cohomcalg/makefile.patch b/pkgs/by-name/co/cohomcalg/makefile.patch
new file mode 100644
index 0000000000000..b74d456642889
--- /dev/null
+++ b/pkgs/by-name/co/cohomcalg/makefile.patch
@@ -0,0 +1,36 @@
+diff --git a/Makefile b/Makefile
+index 1b462a6..4e5ea0c 100644
+--- a/Makefile
++++ b/Makefile
+@@ -5,9 +5,10 @@
+ #########################################################################
+ 
+ # compilers & flags
+-CC        := g++
+-CFLAGS    := -O3
+-LD        := g++
++CC        ?= gcc
++CXX       ?= c++
++CFLAGS    ?= -O3
++CXXFLAGS  ?= -O3
+ # Note: (1) If you want to enforce 32-bit or 64-bit compilation, 
+ #           add "-m32" or "-m64" to both CFLAGS and LDFLAGS.
+ #       (2) If you want to enforce a static linking of all libraries 
+@@ -35,7 +36,7 @@ vpath %.cpp $(COHOMCALG_SRC_DIR)
+ # macros for .c/.cpp dirs
+ define make-goal-cpp
+ $1/%.o: %.cpp
+-	$(CC) $(INCLUDES) $(DEFS) $(CPPFLAGS) $(CXXFLAGS) -c $$< -o $$@
++	$(CXX) $(INCLUDES) $(DEFS) $(CPPFLAGS) $(CXXFLAGS) -c $$< -o $$@
+ endef
+ 
+ define make-goal-c
+@@ -49,7 +50,7 @@ endef
+ all: checkdirs bin/cohomcalg
+ 
+ bin/cohomcalg: $(COHOMCALG_OBJ) $(POLYLIB_OBJ)
+-	$(LD) $^ $(LDFLAGS) -lpthread -o $@
++	$(CXX) $^ $(LDFLAGS) -lpthread -o $@
+ #-static -lsource/polylib-5.22.5/.libs/libpolylib64.a
+ 
+ checkdirs: $(BUILD_DIR)
diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
new file mode 100644
index 0000000000000..b277036b19cae
--- /dev/null
+++ b/pkgs/by-name/co/cohomcalg/package.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+}: stdenv.mkDerivation (final: {
+  pname = "cohomCalg";
+  version = "0.32";
+
+  src = fetchFromGitHub {
+    owner = "BenjaminJurke";
+    repo = "cohomCalg";
+    rev = "v${final.version}";
+    hash = "sha256-9kKKfb8STiCjaHiWgYEQsERNTnOXlwN8axIBJHg43zk=";
+  };
+  patches = [
+    ./makefile.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/cohomcalg $out/bin/cohomcalg
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A software package for computation of sheaf cohomologies for line bundles on toric varieties";
+    homepage = "https://github.com/BenjaminJurke/cohomCalg";
+    license = with licenses; [ gpl3Plus ];
+    mainProgram = "cohomcalg";
+    maintainers = with maintainers; [ alois31 ];
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+})
