From: "Tomas Drtina" <tomas.drtina@blindspot.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.apache-airflow: 2.2.4 -> 2.3.3 Remove broken mark from the package. No longer has super-outdated dependencies.
Date: Tue, 12 Jul 2022 14:28:50 +0000
Message-ID: <181234.patch.9e87eabe5508@nixpkgs.nixlore.dev>
In-Reply-To: <181234@nixpkgs.nixlore.dev>
References: <181234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181234/commits/9e87eabe5508193b1b94e4a39ca091746d110315
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apache-airflow/default.nix |  369 +-
 .../apache-airflow/frontend.nix               |   30 +
 .../apache-airflow/package.json               |   80 -
 .../apache-airflow/providers/ftp.nix          |   19 +
 .../apache-airflow/providers/http.nix         |   24 +
 .../apache-airflow/providers/imap.nix         |   19 +
 .../apache-airflow/providers/sqlite.nix       |   19 +
 .../python-modules/apache-airflow/yarn.lock   | 7740 ---------------
 .../python-modules/apache-airflow/yarn.nix    | 8485 -----------------
 pkgs/development/python-modules/apispec/3.nix |   40 +
 .../development/python-modules/colorlog/4.nix |   26 +
 .../flask-appbuilder/default.nix              |   34 +-
 .../python-modules/flask-wtf/0.nix            |   22 +
 .../python-modules/markdown-it-py/default.nix |    9 +-
 .../marshmallow-sqlalchemy/default.nix        |    4 +-
 .../python-modules/prison/default.nix         |    7 +-
 pkgs/development/python-modules/wtforms/2.nix |   29 +
 pkgs/top-level/python-packages.nix            |    8 +
 18 files changed, 515 insertions(+), 16449 deletions(-)
 create mode 100644 pkgs/development/python-modules/apache-airflow/frontend.nix
 delete mode 100644 pkgs/development/python-modules/apache-airflow/package.json
 create mode 100644 pkgs/development/python-modules/apache-airflow/providers/ftp.nix
 create mode 100644 pkgs/development/python-modules/apache-airflow/providers/http.nix
 create mode 100644 pkgs/development/python-modules/apache-airflow/providers/imap.nix
 create mode 100644 pkgs/development/python-modules/apache-airflow/providers/sqlite.nix
 delete mode 100644 pkgs/development/python-modules/apache-airflow/yarn.lock
 delete mode 100644 pkgs/development/python-modules/apache-airflow/yarn.nix
 create mode 100644 pkgs/development/python-modules/apispec/3.nix
 create mode 100644 pkgs/development/python-modules/colorlog/4.nix
 create mode 100644 pkgs/development/python-modules/flask-wtf/0.nix
 create mode 100644 pkgs/development/python-modules/wtforms/2.nix

[nixlore: this patch is 707133 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
diff --git a/pkgs/development/python-modules/apache-airflow/frontend.nix b/pkgs/development/python-modules/apache-airflow/frontend.nix
diff --git a/pkgs/development/python-modules/apache-airflow/package.json b/pkgs/development/python-modules/apache-airflow/package.json
diff --git a/pkgs/development/python-modules/apache-airflow/providers/ftp.nix b/pkgs/development/python-modules/apache-airflow/providers/ftp.nix
diff --git a/pkgs/development/python-modules/apache-airflow/providers/http.nix b/pkgs/development/python-modules/apache-airflow/providers/http.nix
diff --git a/pkgs/development/python-modules/apache-airflow/providers/imap.nix b/pkgs/development/python-modules/apache-airflow/providers/imap.nix
diff --git a/pkgs/development/python-modules/apache-airflow/providers/sqlite.nix b/pkgs/development/python-modules/apache-airflow/providers/sqlite.nix
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.lock b/pkgs/development/python-modules/apache-airflow/yarn.lock
diff --git a/pkgs/development/python-modules/apache-airflow/yarn.nix b/pkgs/development/python-modules/apache-airflow/yarn.nix
diff --git a/pkgs/development/python-modules/apispec/3.nix b/pkgs/development/python-modules/apispec/3.nix
diff --git a/pkgs/development/python-modules/colorlog/4.nix b/pkgs/development/python-modules/colorlog/4.nix
diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
diff --git a/pkgs/development/python-modules/flask-wtf/0.nix b/pkgs/development/python-modules/flask-wtf/0.nix
diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
diff --git a/pkgs/development/python-modules/marshmallow-sqlalchemy/default.nix b/pkgs/development/python-modules/marshmallow-sqlalchemy/default.nix
diff --git a/pkgs/development/python-modules/prison/default.nix b/pkgs/development/python-modules/prison/default.nix
diff --git a/pkgs/development/python-modules/wtforms/2.nix b/pkgs/development/python-modules/wtforms/2.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e87eabe5508193b1b94e4a39ca091746d110315.patch
