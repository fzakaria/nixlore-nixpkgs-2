From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCrate: fix registryDl
Date: Sun, 28 May 2023 17:21:00 +0000
Message-ID: <234649.patch.d456b861b84a@nixpkgs.nixlore.dev>
In-Reply-To: <234649@nixpkgs.nixlore.dev>
References: <234649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234649/commits/d456b861b84abaa38cea6470f9ef41b20a2ca478
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up to #234066, since I made a mistake
---
 pkgs/build-support/rust/fetchcrate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
index 5a896c39c006..423f4d786fde 100644
--- a/pkgs/build-support/rust/fetchcrate.nix
+++ b/pkgs/build-support/rust/fetchcrate.nix
@@ -17,4 +17,4 @@ assert pname == null || pname == crateName;
   url = "${registryDl}/${crateName}/${version}/download";
 } // lib.optionalAttrs unpack {
   extension = "tar.gz";
-} // removeAttrs args [ "crateName" "pname" "version" "unpack" ])
+} // removeAttrs args [ "crateName" "pname" "registryDl" "version" "unpack" ])
