From: "Ethan Brierley" <ethanboxx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-generate-config: Add help message when `btrfs subvol` fails for non root user
Date: Sat, 22 Jul 2023 12:47:32 +0000
Message-ID: <244826.patch.e81fac5a57cc@nixpkgs.nixlore.dev>
In-Reply-To: <244826@nixpkgs.nixlore.dev>
References: <244826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244826/commits/e81fac5a57cc75364231afd4fbeb3625eb7152d9
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I first tried running `nixos-generate-config` on my NixOS install I bumped into this error. I did not think to try as root so I decided to Google the issue.

It seems that I wasn't the only one unsure of how to fix it. There was a post on reddit asking my question. https://www.reddit.com/r/NixOS/comments/yv44zx/comment/iwr7n85/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button

I hope that this improved error will reduce potential confusion.
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 7d0c5898e23d..5f1d8313d718 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -452,7 +452,11 @@ EOF
     if ($fsType eq "btrfs") {
         my ($status, @info) = runCommand("@btrfs@ subvol show $rootDir$mountPoint");
         if ($status != 0 || join("", @info) =~ /ERROR:/) {
-            die "Failed to retrieve subvolume info for $mountPoint\n";
+            my $error = "Failed to retrieve subvolume info for $mountPoint\n";
+            if (join("", @info) =~ /Operation not permitted/ && $> != 0) {
+                die "Not permitted: ", $error, "Help: consider retrying as root\n";
+            }
+            die $error;
         }
         my @ids = join("\n", @info) =~ m/^(?!\/\n).*Subvolume ID:[ \t\n]*([0-9]+)/s;
         if ($#ids > 0) {
