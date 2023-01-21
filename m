From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/initrd-ssh: update renamed sshd config options
Date: Sat, 21 Jan 2023 19:34:54 +0000
Message-ID: <211979.patch.549952b2e072@nixpkgs.nixlore.dev>
In-Reply-To: <211979@nixpkgs.nixlore.dev>
References: <211979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211979/commits/549952b2e0720727d5a260d1e2c7501c5a04f45b
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/initrd-ssh.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 701d242abc15..64b5d45ce733 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -132,9 +132,9 @@ in
       Ciphers ${concatStringsSep "," sshdCfg.ciphers}
       MACs ${concatStringsSep "," sshdCfg.macs}
 
-      LogLevel ${sshdCfg.logLevel}
+      LogLevel ${sshdCfg.settings.LogLevel}
 
-      ${if sshdCfg.useDns then ''
+      ${if sshdCfg.options.UseDns then ''
         UseDNS yes
       '' else ''
         UseDNS no
