From: "Moritz 'e1mo' Fromm" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-xmpp-alerts: Fix build by removing unittestCheckHook argument
Date: Sat, 17 Sep 2022 09:51:26 +0000
Message-ID: <191631.patch.cddc669b0bb1@nixpkgs.nixlore.dev>
In-Reply-To: <191631@nixpkgs.nixlore.dev>
References: <191631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191631/commits/cddc669b0bb16545546b131fcfe8d7d711262bb4
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #185430 the `unittestCheckHook` argument was introduced, causing the
derivation to fail building since the `unittestCheckHook` is not passed.
However the original PR already used the `unittestCheckHook` from
`python3Packages`.
---
 pkgs/servers/monitoring/prometheus/xmpp-alerts.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
index 437856c0350c..f34d22a5faa8 100644
--- a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
+++ b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
@@ -2,7 +2,6 @@
 , fetchFromGitHub
 , python3Packages
 , prometheus-alertmanager
-, unittestCheckHook
 }:
 
 python3Packages.buildPythonApplication rec {
