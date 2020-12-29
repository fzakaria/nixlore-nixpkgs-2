From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/prometheus: improve the tag_separator description
Date: Tue, 29 Dec 2020 18:17:30 +0000
Message-ID: <107895.patch.53796fd70f49@nixpkgs.nixlore.dev>
In-Reply-To: <107895@nixpkgs.nixlore.dev>
References: <107895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107895/commits/53796fd70f49d7f80194c866d49846468dd48332
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index d46cacec0a70..dc8347fbc970 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -600,7 +600,11 @@ let
       '';
 
       tag_separator = mkDefOpt types.str "," ''
-        The tag separator is used to separate the tags on concatenation.
+        The tag separator used to separate concatenated GCE instance network tags.
+
+        See the GCP documentation on network tags for more information: <link
+        xlink:href="https://cloud.google.com/vpc/docs/add-remove-network-tags"
+        />
       '';
     };
   };
