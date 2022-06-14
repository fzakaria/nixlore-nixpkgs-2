From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos-generate-config: nixpkgs.system -> nixpkgs.hostPlatform
Date: Tue, 14 Jun 2022 18:57:42 +0000
Message-ID: <177672.patch.fc0971f4364f@nixpkgs.nixlore.dev>
In-Reply-To: <177672@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672/commits/fc0971f4364fa7f8bfbae3bb789fb7e22128a7c7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-generate-config.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 5674bf348d10..65b5c0331f42 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -90,7 +90,7 @@ if ($status != 0 || join("", @systemLines) =~ /error/) {
     die "Failed to retrieve current system type from nix.\n";
 }
 my $system = substr(@systemLines[0], 0, -1);
-push @attrs, "nixpkgs.system = lib.mkDefault $system;";
+push @attrs, "nixpkgs.hostPlatform = lib.mkDefault $system;";
 
 
 my $cpuinfo = read_file "/proc/cpuinfo";
