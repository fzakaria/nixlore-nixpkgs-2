From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs: allow overriding version argument
Date: Wed, 28 Dec 2022 09:20:59 +0000
Message-ID: <208079.patch.093433b9f013@nixpkgs.nixlore.dev>
In-Reply-To: <208079@nixpkgs.nixlore.dev>
References: <208079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208079/commits/093433b9f013090039278ed513ee43b9b82bec79
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to use .override to change the version as it's being
used in the derivation builder function, not just as a final derivation
property (which would be .overrideAttrs). The version argument is used
to determine other aspects of the final build, like which patches to
apply: if you pass in a newer source (which you /can/ do using
.overrideAttrs), the derivation builder won't know that and will still
give you the patches for the older source.

Example of what you would want to do:

    pkgs.emacs.overrideAttrs (_: {
      version = "30.0-git";
      src = latest-emacs-src-from-master;
    })

That will override the ‘version’ property on the derivation (good) but
it won't override the ‘version’ argument as used by the rest of the
file, notably the patch selection's if-guard. So you'll end up with a
failed patch.

Example of what you can do after this patch has been applied to nixpkgs:

    pkgs.emacs.override ({
      version = "30.0-git";
    }).overrideAttrs (_: {
      src = latest-emacs-src-from-master;
    })
---
 pkgs/applications/editors/emacs/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index d6ce650fb8ad..6b879fe2224b 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -33,6 +33,7 @@
 , srcRepo ? true, autoreconfHook ? null, texinfo ? null
 , siteStart ? ./site-start.el
 , nativeComp ? true
+, version ? version
 , withAthena ? false
 , withToolkitScrollBars ? true
 , withPgtk ? false, gtk3 ? null
