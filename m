From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maubot: init at 0.1.1
Date: Thu, 20 May 2021 02:50:01 +0000
Message-ID: <123760.patch.5838ab44c462@nixpkgs.nixlore.dev>
In-Reply-To: <123760@nixpkgs.nixlore.dev>
References: <123760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760/commits/5838ab44c4621408dcb459143afdd7d20202f94b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/maubot/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/maubot/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/maubot/default.nix b/pkgs/applications/networking/instant-messengers/maubot/default.nix
new file mode 100644
index 000000000000..597ef972da75
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/maubot/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, python3
+}:
+
+with python3.pkgs; buildPythonApplication rec {
+  pname = "maubot";
+  version = "0.1.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m2n9ly38gqf301qpw38fc6dqx78amf9i2lkyyifvzr1kvky4gv9";
+  };
+
+  propagatedBuildInputs = [
+    aiohttp
+    alembic
+    attrs
+    bcrypt
+    click
+    colorama
+    CommonMark
+    jinja2
+    mautrix
+    packaging
+    pyinquirer
+    ruamel_yaml
+    sqlalchemy
+    yarl
+  ];
+
+  checkPhase = ''
+    $out/bin/mbc --help > /dev/null
+  '';
+
+  pythonImportsCheck = [
+    "maubot"
+  ];
+
+  meta = with lib; {
+    description = "A plugin-based Matrix bot system written in Python";
+    homepage = "https://github.com/maubot/maubot";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70765f80a149..6993c83e6036 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6181,6 +6181,8 @@ in
 
   matrix-corporal = callPackage ../servers/matrix-corporal { };
 
+  maubot = callPackage ../applications/networking/instant-messengers/maubot { };
+
   mautrix-signal = recurseIntoAttrs (callPackage ../servers/mautrix-signal { });
 
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
