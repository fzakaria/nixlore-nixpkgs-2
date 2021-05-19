From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: add openssl to buildInputs
Date: Wed, 19 May 2021 15:00:09 +0000
Message-ID: <123693.patch.f26200f3b850@nixpkgs.nixlore.dev>
In-Reply-To: <123693@nixpkgs.nixlore.dev>
References: <123693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123693/commits/f26200f3b850ba7c3946dffa7a460f4b4e75ed75
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be included regardless of whether tests are run or not, and
overriding the package to disable tests would break this package up
until this change.
---
 pkgs/servers/matrix-synapse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 21cd4a6b86c7..b503bb554fe9 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -24,6 +24,8 @@ buildPythonApplication rec {
     ./homeserver-script.patch
   ];
 
+  buildInputs = [ openssl ];
+
   propagatedBuildInputs = [
     setuptools
     bcrypt
