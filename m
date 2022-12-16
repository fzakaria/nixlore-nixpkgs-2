From: "jamiesteven" <jamies@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] most: 5.1.0 -> 5.2.0 https://www.jedsoft.org/releases/most/
Date: Fri, 16 Dec 2022 20:31:12 +0000
Message-ID: <206450.patch.54034e29397b@nixpkgs.nixlore.dev>
In-Reply-To: <206450@nixpkgs.nixlore.dev>
References: <206450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206450/commits/54034e29397b52d9fd2c1551400af95ae8ee39c0
X-GitHub-Login: tacomilkshake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update most package version. Removed build patch as fix as been added to upstream build files by package maintainer.
---
 pkgs/tools/misc/most/parallel-make.patch | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 pkgs/tools/misc/most/parallel-make.patch

diff --git a/pkgs/tools/misc/most/parallel-make.patch b/pkgs/tools/misc/most/parallel-make.patch
deleted file mode 100644
index 07c2e47c673e..000000000000
--- a/pkgs/tools/misc/most/parallel-make.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-Upstream commit c9cfad50a ("src/Makefile.in: Avoid a race condition
-when performing a parallel build")
-
---- a/src/Makefile.in
-+++ b/src/Makefile.in
-@@ -54,6 +54,12 @@ COMPILE_CMD = $(CC) -c $(ALL_CFLAGS) -DMOST_SYSTEM_INITFILE='"$(SYS_INITFILE)"'
- all: $(EXEC)
- $(EXEC): $(OBJDIR) $(CONFIG_H) slangversion $(OBJDIR)/$(EXEC)
- 	@echo $(EXEC) created in $(OBJDIR)
-+
-+# C source files include autogenrated "config.h". Make sure
-+# it's available before the compilation. Pessimistically assume
-+# any source file can depend on "config.h".
-+$(OBJS) $(OBJDIR)/chkslang.o: $(CONFIG_H)
-+
- $(OBJDIR)/$(EXEC): $(OBJS)
- 	cd $(OBJDIR); $(CC) $(OFILES) -o $(EXEC) $(LDFLAGS) $(EXECLIBS)
- #
