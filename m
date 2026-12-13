From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: can't compile from source when sandboxed on aarch64-darwin (Tahoe)
Date: Sun, 13 Dec 2026 23:06:10 +0000
Message-ID: <520441.c7682250189@nixpkgs.nixlore.dev>
In-Reply-To: <520441@nixpkgs.nixlore.dev>
References: <520441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520441#issuecomment-7682250189
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can also fix this by patching emacs to ignore errors from `file-expand-wildcards`, but this is technically a behavior change:

```patch
diff --git a/pkgs/applications/editors/emacs/gnutls-get-files-ignore-errors.patch b/pkgs/applications/editors/emacs/gnutls-get-files-ignore-errors.patch
new file mode 100644
index 000000000000..6e2e1e6a8d79
--- /dev/null
+++ b/pkgs/applications/editors/emacs/gnutls-get-files-ignore-errors.patch
@@ -0,0 +1,14 @@
+diff --git a/lisp/net/gnutls.el b/lisp/net/gnutls.el
+index aa0eb7e08de..f75dc988a51 100644
+--- a/lisp/net/gnutls.el
++++ b/lisp/net/gnutls.el
+@@ -376,7 +376,8 @@ defaults to GNUTLS_VERIFY_ALLOW_X509_V1_CA_CRT."
+ (defun gnutls--get-files (files)
+   (cl-loop for f in files
+            if f do (setq f (if (functionp f) (funcall f) f))
+-           append (cl-delete-if-not #'file-exists-p (file-expand-wildcards f t))))
++           append (cl-delete-if-not #'file-exists-p
++                                    (ignore-errors (file-expand-wildcards f t)))))
+
+ (defun gnutls-trustfiles ()
+   "Return a list of usable trustfiles."
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 435e2750b213..42b6cce66fb4 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -164,6 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     patches fetchpatch
     ++ [
       ./load-the-early-default-library-after-early-init.el.patch
+      ./gnutls-get-files-ignore-errors.patch
     ]
     ++ lib.optionals withNativeCompilation [
       (replaceVars ./native-comp-driver-options-30.patch {
```
