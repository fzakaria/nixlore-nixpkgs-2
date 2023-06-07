From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] home-assistant-component-tests: disable xdist
Date: Wed, 07 Jun 2023 21:57:33 +0000
Message-ID: <236534.patch.6ec6e8cda048@nixpkgs.nixlore.dev>
In-Reply-To: <236534@nixpkgs.nixlore.dev>
References: <236534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236534/commits/6ec6e8cda048df9cacd3df1a48576baf40859421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have enough components that we can parallelize them when tested in
bulk, but even with one xdist thread some tests fail every once in a
while.
---
 pkgs/servers/home-assistant/tests.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 87aacda6f8c3..91a902a8a2d7 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -87,7 +87,6 @@ in lib.listToAttrs (map (component: lib.nameValuePair component (
     dontUsePytestXdist = true;
 
     pytestFlagsArray = lib.remove "tests" old.pytestFlagsArray
-      ++ [ "--numprocesses=2" ]
       ++ extraPytestFlagsArray.${component} or [ ]
       ++ [ "tests/components/${component}" ];
 
