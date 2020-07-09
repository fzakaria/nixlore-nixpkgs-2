From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-lsp: init at 2020-07-07
Date: Thu, 09 Jul 2020 12:32:15 +0000
Message-ID: <92675.c656099712@nixpkgs.nixlore.dev>
In-Reply-To: <92675@nixpkgs.nixlore.dev>
References: <92675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92675#issuecomment-656099712
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>But I could crash the server using emacs & eglot:

ocaml-lsp uses [textDocumentItem](https://microsoft.github.io/language-server-protocol/specification#textDocumentItem)'s`languageId` to identify the [OCaml syntax to be used](https://github.com/ocaml/ocaml-lsp/blob/61686edf88b8f893862f9aa152be64e17c92295f/ocaml-lsp-server/src/document.ml#L32-L38).  
Currently eglot builds `languageId` from `major-mode`, and doesn't offer a way to customize it; so you need patch it for `tuareg-mode`:
```diff
--- i/eglot.el
+++ w/eglot.el
@@ -1648,9 +1648,11 @@ THINGS are either registrations or unregisterations (sic)."
   (append
    (eglot--VersionedTextDocumentIdentifier)
    (list :languageId
-         (if (string-match "\\(.*\\)-mode" (symbol-name major-mode))
-             (match-string 1 (symbol-name major-mode))
-           "unknown")
+         (if (eq major-mode 'tuareg-mode)
+             "ocaml"
+           (if (string-match "\\(.*\\)-mode" (symbol-name major-mode))
+               (match-string 1 (symbol-name major-mode))
+             "unknown"))
          :text
          (eglot--widening
           (buffer-substring-no-properties (point-min) (point-max))))))
```
I didn't have the time to submit a proper patch to Eglot
