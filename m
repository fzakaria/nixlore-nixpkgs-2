From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rabbitmq-server: add changelog to meta
Date: Sat, 01 Jul 2023 09:34:35 +0000
Message-ID: <240881.patch.ce525957545a@nixpkgs.nixlore.dev>
In-Reply-To: <240881@nixpkgs.nixlore.dev>
References: <240881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240881/commits/ce525957545a0d307856b1ab8816b589871d65fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 84a3f6a93e98..d6ae074ced95 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ unzip xmlto docbook_xml_dtd_45 docbook_xsl zip rsync python3 ];
+
   buildInputs = [ erlang elixir libxml2 libxslt glibcLocales ]
     ++ lib.optionals stdenv.isDarwin [ AppKit Carbon Cocoa ];
 
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
     "PREFIX=${placeholder "out"}"
     "RMQ_ERLAPP_DIR=${placeholder "out"}"
   ];
+
   installTargets = [ "install" "install-man" ];
 
   preBuild = ''
@@ -86,6 +88,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.rabbitmq.com/";
     description = "An implementation of the AMQP messaging protocol";
+    changelog = "https://github.com/rabbitmq/rabbitmq-server/releases/tag/v${version}";
     license = licenses.mpl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [ turion ];
