From: "5aaee9" <jiduye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] feat: add warpper path
Date: Thu, 24 Mar 2022 09:56:58 +0000
Message-ID: <165588.patch.90147e03d83a@nixpkgs.nixlore.dev>
In-Reply-To: <165588@nixpkgs.nixlore.dev>
References: <165588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165588/commits/90147e03d83a41d25b9cf011150e1b85e031440e
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch b/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch
index ca14bd1672ef..27242b218328 100644
--- a/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch
+++ b/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch
@@ -16,10 +16,10 @@ index 253fbafef..815a2e1e0 100644
  
  const (
 -	defaultPath          = "/bin:/usr/bin:/usr/local/bin:/sbin"
-+	defaultPath          = "/bin:/usr/bin:/usr/local/bin:/sbin:/run/current-system/sw/bin"
++	defaultPath          = "/bin:/usr/bin:/usr/local/bin:/sbin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/run/wrappers/bin"
  	defaultEnvPath       = "PATH=" + defaultPath
 -	defaultRootPath      = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
-+	defaultRootPath      = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
++	defaultRootPath      = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/run/wrappers/bin"
  	defaultEnvRootPath   = "PATH=" + defaultRootPath
  	defaultTerm          = "xterm"
  	defaultLoginDefsPath = "/etc/login.defs"
