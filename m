From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] ansible_2_6: mark as insecure
Date: Sun, 07 Jun 2020 22:43:37 +0000
Message-ID: <89776.patch.905b027331a1@nixpkgs.nixlore.dev>
In-Reply-To: <89776@nixpkgs.nixlore.dev>
References: <89776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89776/commits/905b027331a12f53b5a748b36d340c91834f95dd
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ansible 2.6 went EOL in 2019/11/06 and several CVEs have since come up.
---
 pkgs/tools/admin/ansible/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
index a28b5be6f7ed..731eac0ae3d4 100644
--- a/pkgs/tools/admin/ansible/default.nix
+++ b/pkgs/tools/admin/ansible/default.nix
@@ -33,5 +33,10 @@ rec {
       url = "https://releases.ansible.com/ansible/${pname}-${version}.tar.gz";
       sha256 = "02ra9q2mifyawn0719y78wrbqzik73aymlzwi90fq71jgyfvkkqn";
     };
+
+    meta.knownVulnerabilities = [
+      # https://access.redhat.com/support/policy/updates/ansible-engine
+      "Ansible 2.6 is End-of-Life since 2019/11/06 and affected by multiple CVEs."
+    ];
   }));
 }
