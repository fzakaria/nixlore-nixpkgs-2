From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapFirefox: move back into $out
Date: Tue, 10 May 2022 11:21:18 +0000
Message-ID: <172323.patch.b0f5004a06d1@nixpkgs.nixlore.dev>
In-Reply-To: <172323@nixpkgs.nixlore.dev>
References: <172323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172323/commits/b0f5004a06d1d2e076c571a67a2f35ca28975d4d
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 1a5556b82bea..2efd9422328e 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -219,6 +219,8 @@ let
           ln -sfT "$target" "$out/$l"
         done
 
+        cd "$out"
+
         # create the wrapper
 
         executablePrefix="$out/bin"
