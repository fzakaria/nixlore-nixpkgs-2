From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/sozu: add descriptions to options that are missing them
Date: Wed, 21 Apr 2021 00:33:49 +0000
Message-ID: <120010.patch.6e5fe142fb5b@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010/commits/6e5fe142fb5bee7b9e74fe1d06d0dbdc1598c5c8
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sozu.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
index 9304ef97b95e..0524a97d66af 100644
--- a/nixos/modules/services/networking/sozu.nix
+++ b/nixos/modules/services/networking/sozu.nix
@@ -275,7 +275,7 @@ in
 
     settings = mkOption {
       description = ''
-        Ssettings that will be parsed into Sozu's <literal>config.toml</literal>.
+        Settings that will be parsed into Sozu's <literal>config.toml</literal>.
         Documentation <link xlink:href="https://github.com/sozu-proxy/sozu/blob/master/doc/configure.md">here</link>.
         Also see example.
       '';
@@ -313,6 +313,9 @@ in
 
             listeners = mkOption {
               default = [];
+
+              description = "Configuration options specific to a TCP listen socket.";
+
               example = [
                 # Example for an HTTP (plaintext) listener
                 {
@@ -384,6 +387,8 @@ in
             applications = mkOption {
               default = {};
 
+              description = "These applications will be routed by sozu directly from the start";
+
               example = {
                 # Every application has an "application ID", here it is "MyApp".
                 # This is an example of a routing configuration for the HTTP and HTPPS proxies
@@ -471,6 +476,13 @@ in
             metrics = mkOption {
               default = {};
 
+              description = ''
+                Various statistics can be sent to a server that supports the statsd protocol.
+                You can see those statistics with sozuctl, like this:
+                <literal>sozuctl metrics</literal>
+                or <literal>sozuctl metrics --json</literal> for machine consumption
+              '';
+
               example = {
                 address = "127.0.0.1:8125";
                 # use InfluxDB's statsd protocol flavor to add tags
