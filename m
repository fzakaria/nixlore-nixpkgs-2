From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/custom-ca: make more reliable
Date: Thu, 28 Apr 2022 08:10:11 +0000
Message-ID: <170746.patch.3d4b962c678b@nixpkgs.nixlore.dev>
In-Reply-To: <170746@nixpkgs.nixlore.dev>
References: <170746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170746/commits/3d4b962c678b4f669130fe78a6e8e5ca302effd0
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Midori sometime fails to display the page, even if it's
supposedly fully loaded. Reloading with ctrl-r fixes it.
---
 nixos/tests/custom-ca.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
index 91d80dc0dea1..8e91bd3eead2 100644
--- a/nixos/tests/custom-ca.nix
+++ b/nixos/tests/custom-ca.nix
@@ -168,6 +168,8 @@ let
               "alice", f"{command} https://good.example.com >&2 &"
           )
           wait_for_window_as("alice", "${browser}")
+          machine.sleep(4)
+          execute_as("alice", "xdotool key ctrl+r")  # reload to be safe
           machine.wait_for_text("It works!")
           machine.screenshot("good${browser}")
           execute_as("alice", "xdotool key ctrl+w")  # close tab
