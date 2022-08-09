From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME System Monitor cannot kill a process owned by root
Date: Tue, 09 Aug 2022 10:18:29 +0000
Message-ID: <185764.c1209192103@nixpkgs.nixlore.dev>
In-Reply-To: <185764@nixpkgs.nixlore.dev>
References: <185764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185764#issuecomment-1209192103
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more appropriate fix to be upstreamed.
```cpp
diff --git a/src/gsm_pkexec.cpp b/src/gsm_pkexec.cpp
index 868969ba..4060846e 100644
--- a/src/gsm_pkexec.cpp
+++ b/src/gsm_pkexec.cpp
@@ -33,6 +33,8 @@ gboolean gsm_pkexec_create_root_password_dialog(const char *command)
 gboolean
 procman_has_pkexec(void)
 {
-    return g_file_test("/usr/bin/pkexec", G_FILE_TEST_EXISTS);
+    gchar *command = g_find_program_in_path("pkexec");
+    g_free(command);
+    return (command != NULL) ? TRUE : FALSE;
 }
```
