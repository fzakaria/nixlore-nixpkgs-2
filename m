From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-fhs-userenv-bubblewrap: disable unshare* args by default
Date: Tue, 01 Nov 2022 02:29:51 +0000
Message-ID: <198869.patch.245efa084379@nixpkgs.nixlore.dev>
In-Reply-To: <198869@nixpkgs.nixlore.dev>
References: <198869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198869/commits/245efa084379227659e033c39cd27d5c6c8d648b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bwrap's usage in build-fhs-userenv-bubblewrap is for compatibility and not intended as a sandboxing measure

Disabling unshare by default reduces the chance programs will fail to run due to unexpected sandboxing.
---
 .../build-fhs-userenv-bubblewrap/default.nix           | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index 60092b8bf215..3e1275de5a34 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -10,12 +10,12 @@ args @ {
 , passthru ? {}
 , extraBwrapArgs ? []
 , extraBeforeLaunchCommand ? ""
-, unshareUser ? true
-, unshareIpc ? true
-, unsharePid ? true
+, unshareUser ? false
+, unshareIpc ? false
+, unsharePid ? false
 , unshareNet ? false
-, unshareUts ? true
-, unshareCgroup ? true
+, unshareUts ? false
+, unshareCgroup ? false
 , dieWithParent ? true
 , ...
 }:
