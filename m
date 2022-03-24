From: "5aaee9" <jiduye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] path: remove non-exist path
Date: Thu, 24 Mar 2022 09:56:56 +0000
Message-ID: <165588.patch.9e20052447db@nixpkgs.nixlore.dev>
In-Reply-To: <165588@nixpkgs.nixlore.dev>
References: <165588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165588/commits/9e20052447db9dd7d8900265fbedfc2cd74e4c2c
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch b/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch
index ca14bd1672ef..18382ea872f7 100644
--- a/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch
+++ b/pkgs/servers/teleport/0001-fix-add-nix-path-to-exec-env.patch
@@ -16,10 +16,10 @@ index 253fbafef..815a2e1e0 100644
  
  const (
 -	defaultPath          = "/bin:/usr/bin:/usr/local/bin:/sbin"
-+	defaultPath          = "/bin:/usr/bin:/usr/local/bin:/sbin:/run/current-system/sw/bin"
++	defaultPath          = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin"
  	defaultEnvPath       = "PATH=" + defaultPath
 -	defaultRootPath      = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
-+	defaultRootPath      = "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/etc/profiles/per-user/root/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
++	defaultRootPath      = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin"
  	defaultEnvRootPath   = "PATH=" + defaultRootPath
  	defaultTerm          = "xterm"
  	defaultLoginDefsPath = "/etc/login.defs"
