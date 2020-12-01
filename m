From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cacert: fix certificate denylist
Date: Tue, 01 Dec 2020 11:58:59 +0000
Message-ID: <105568.rc533354893@nixpkgs.nixlore.dev>
In-Reply-To: <105568.patch.b1f9e9c25935@nixpkgs.nixlore.dev>
References: <105568@nixpkgs.nixlore.dev> <105568.patch.b1f9e9c25935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105568#discussion_r533354893
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/fix-unicode-ca-names.patch b/pkgs/data/misc/cacert/fix-unicode-ca-names.patch
> @@ -1,20 +0,0 @@
> [...]
> -         if line.startswith('#') or len(line) == 0:
> -             continue
> -@@ -101,7 +101,7 @@
> -     if obj['CKA_CLASS'] != 'CKO_NSS_TRUST':
> -         continue
> -     if obj['CKA_LABEL'] in blacklist:
> --        print("Certificate %s blacklisted, ignoring." % obj['CKA_LABEL'])
> -+        print("Certificate %s blacklisted, ignoring." % unicode(obj['CKA_LABEL']).encode('utf-8'))

I am guessing this patch isn't required with python3 as `str` now handles unicode (better)?
