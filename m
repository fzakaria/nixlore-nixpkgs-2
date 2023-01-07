From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-unwrapped: configure appstream metadata
Date: Sat, 07 Jan 2023 16:36:53 +0000
Message-ID: <209512.patch.7143876eb408@nixpkgs.nixlore.dev>
In-Reply-To: <209512@nixpkgs.nixlore.dev>
References: <209512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209512/commits/7143876eb4088fc907ab996e628296e6a88a76c9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/thunderbird/packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index e3a370c35259..aa3cd6384872 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -6,6 +6,8 @@ let
     inherit version updateScript;
     application = "comm/mail";
     applicationName = "Mozilla Thunderbird";
+    appstreamMetadataSourceFile = "../comm/taskcluster/docker/tb-flatpak/org.mozilla.Thunderbird.appdata.xml.in";
+    appstreamDistributionName = "org.mozilla.Thunderbird";
     binaryName = pname;
     src = fetchurl {
       url = "mirror://mozilla/thunderbird/releases/${version}/source/thunderbird-${version}.source.tar.xz";
