From: "Konrad Borowski" <konrad.borowski@kontomatik.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wrappers: require argc to be at least one
Date: Wed, 26 Jan 2022 08:03:58 +0000
Message-ID: <156822.patch.2a6a3d2c4762@nixpkgs.nixlore.dev>
In-Reply-To: <156822@nixpkgs.nixlore.dev>
References: <156822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156822/commits/2a6a3d2c47626782f604a1fb4ec506c834efb47a
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuid applications were exploited in the past with an empty
argv, such as pkexec using CVE-2021-4034.
---
 nixos/modules/security/wrappers/wrapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index 49fc6c0ad532..a21ec500208d 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -170,6 +170,7 @@ int readlink_malloc(const char *p, char **ret) {
 }
 
 int main(int argc, char **argv) {
+    ASSERT(argc >= 1);
     char *self_path = NULL;
     int self_path_size = readlink_malloc("/proc/self/exe", &self_path);
     if (self_path_size < 0) {
