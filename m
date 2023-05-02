From: "Jure Varlec" <jure@varlec.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fstrim: fix overriding the timer interval
Date: Tue, 02 May 2023 01:33:50 +0000
Message-ID: <229388.patch.f5bf638e5f13@nixpkgs.nixlore.dev>
In-Reply-To: <229388@nixpkgs.nixlore.dev>
References: <229388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229388/commits/f5bf638e5f13f92ee3eb3f130469d697cce62b75
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OnCalendar systemd setting is additive. To clear the setting defined
by the pre-existing unit file, it has to be set first to an empty
string, then to the desired value.

(cherry picked from commit 44438e0dcdf800809e1bf1bed78dea90bb35037a)
---
 nixos/modules/services/misc/fstrim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
index 36b5f9c8cca1..55fb24e29272 100644
--- a/nixos/modules/services/misc/fstrim.nix
+++ b/nixos/modules/services/misc/fstrim.nix
@@ -34,7 +34,7 @@ in {
 
     systemd.timers.fstrim = {
       timerConfig = {
-        OnCalendar = cfg.interval;
+        OnCalendar = [ "" cfg.interval ];
       };
       wantedBy = [ "timers.target" ];
     };
