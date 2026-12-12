From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tailscale: wrapper -> su package
Date: Sat, 12 Dec 2026 22:16:39 +0000
Message-ID: <601550.patch.307518b1986b@nixpkgs.nixlore.dev>
In-Reply-To: <601550@nixpkgs.nixlore.dev>
References: <601550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601550/commits/307518b1986b2b564f195bfc4efb852a13fa5eac
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale runs as root, so it does not need the wrappers.
This also lets people without wrappers installed to use
taildrive.
---
 nixos/modules/services/networking/tailscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 4e1e6659b8cf..60e53c5f3ae2 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -166,7 +166,7 @@ in
       wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       path = [
-        (dirOf config.security.wrapperDir) # for `su` to use taildrive with correct access rights
+        pkgs.su # Taildrive requires `su`. Since tailscale runs as root, it does not need the wrapper dir.
         pkgs.procps # for collecting running services (opt-in feature)
         pkgs.getent # for `getent` to look up user shells
         pkgs.kmod # required to pass tailscale's v6nat check
