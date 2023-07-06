From: "Sophie Tauchert" <sophie.tauchert@relaxdays.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] nixos/synapse: remove obsolete log context
Date: Thu, 06 Jul 2023 21:32:03 +0000
Message-ID: <241973.patch.857b4932eca9@nixpkgs.nixlore.dev>
In-Reply-To: <241973@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973/commits/857b4932eca927df0f2cb1ac8bbbae72a0960c0b
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/matrix-org/synapse/commit/0304ad0c3d79e44e78f9658e71f1e1533e3aa4e2 for when this was removed upstream
---
 nixos/modules/services/matrix/synapse-log_config.yaml | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/services/matrix/synapse-log_config.yaml b/nixos/modules/services/matrix/synapse-log_config.yaml
index d85bdd1208f9..c4b2b0d8acf5 100644
--- a/nixos/modules/services/matrix/synapse-log_config.yaml
+++ b/nixos/modules/services/matrix/synapse-log_config.yaml
@@ -6,16 +6,10 @@ formatters:
     journal_fmt:
         format: '%(name)s: [%(request)s] %(message)s'
 
-filters:
-    context:
-        (): synapse.util.logcontext.LoggingContextFilter
-        request: ""
-
 handlers:
     journal:
         class: systemd.journal.JournalHandler
         formatter: journal_fmt
-        filters: [context]
         SYSLOG_IDENTIFIER: synapse
 
 root:
