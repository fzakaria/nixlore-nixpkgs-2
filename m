From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane-backends' canon driver segfault
Date: Sun, 25 Jun 2023 12:19:11 +0000
Message-ID: <239726.c1606063181@nixpkgs.nixlore.dev>
In-Reply-To: <239726@nixpkgs.nixlore.dev>
References: <239726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239726#issuecomment-1606063181
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a gitlab account and would find creating one just for such a tiny issue a bit cumbersome, so I would rather not deal with that myself... for now, I'll patch it locally with: (In accordance with https://gitlab.com/sane-project/backends/-/blob/1.2.1/backend/canon-sane.c#L676, urgh I hate hardcoded string values)
```diff
diff --git a/backend/canon.c b/backend/canon.c
index d17cd01a4..6a0b8aa07 100644
--- a/backend/canon.c
+++ b/backend/canon.c
@@ -166,6 +166,7 @@ static const SANE_String_Const mode_list_fb1200[] = {
 static const SANE_String_Const tpu_dc_mode_list[] = {
   SANE_I18N("No transparency correction"),
   SANE_I18N("Correction according to film type"),
+  SANE_I18N("Correction according to transparency ratio (unhandled)"),
   SANE_I18N("Correction according to transparency ratio"),
   0
 };
```
