From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/borgbackup: Improve documentation for the new options
Date: Wed, 30 Sep 2020 20:15:45 +0000
Message-ID: <99196.patch.4f26fd09368a@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196/commits/4f26fd09368a1d7e155eed667d63c3d75221c2f8
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 744f54d76bfc..76416ba35d93 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -339,7 +339,11 @@ in {
             description = ''
               Backups are delayed by a uniformly random amount of time up to
               the value. Useful to stagger remote backups on a weak network
-              connection.
+              connection. Must be in the format described in
+              <citerefentry><refentrytitle>systemd.time</refentrytitle>
+              <manvolnum>7</manvolnum></citerefentry>. Either a unit-less value
+              (in seconds) or a time span value, e.g.,
+              <literal>"5min 20s"</literal>.
             '';
             example = "5 min";
           };
@@ -350,11 +354,12 @@ in {
             description = ''
               Whether and how soon a failed backup should be restarted.
               Must be in the format described in
-              <citerefentry><refentrytitle>systemd.service</refentrytitle>
-              <manvolnum>7</manvolnum></citerefentry>.
-              If you do not want a failed backup to restart
-              automatically, use <literal>null</literal>.
-            '';
+              <citerefentry><refentrytitle>systemd.time</refentrytitle>
+              <manvolnum>7</manvolnum></citerefentry>. Either a unit-less value
+              (in seconds) or a time span value, e.g.,
+              <literal>"5min 20s"</literal>.
+              If you do not want a failed backup to restart automatically, use
+              <literal>null</literal>.  '';
             example = "10 min";
           };
 
