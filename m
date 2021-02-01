From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: backport support for OWE
Date: Mon, 01 Feb 2021 08:46:08 +0000
Message-ID: <111498.c770682814@nixpkgs.nixlore.dev>
In-Reply-To: <111498@nixpkgs.nixlore.dev>
References: <111498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111498#issuecomment-770682814
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, WTF.

On https://www.spinics.net/lists/hostap/msg06611.html, we can see the diff
```diff
-	const char *capabilities[10] = { NULL, NULL, NULL, NULL, NULL, NULL,
-					NULL, NULL, NULL, NULL };
+	const char *capabilities[11] = { NULL };
```
while on the official mailing list https://w1.fi/cgit/hostap/patch/?id=7800725afb27397f7d6033d4969e2aeb61af4737, we end up with:
```diff
-	const char *capabilities[10] = { NULL, NULL, NULL, NULL, NULL, NULL,
-					NULL, NULL, NULL, NULL };
+	const char *capabilities[11];
```
Same mailing list header for both emails:
```
    To: hostap@xxxxxxxxxxxxxxxxxxx
    Subject: [PATCH] dbus: export OWE capability and OWE BSS key_mgmt
    From: Beniamino Galvani <bgalvani@xxxxxxxxxx>
    Date: Sun, 13 Oct 2019 15:18:54 +0200
    Cc: Beniamino Galvani <bgalvani@xxxxxxxxxx>
```
```
From 7800725afb27397f7d6033d4969e2aeb61af4737 Mon Sep 17 00:00:00 2001
From: Beniamino Galvani <bgalvani@redhat.com>
Date: Sun, 13 Oct 2019 15:18:54 +0200
Subject: dbus: Export OWE capability and OWE BSS key_mgmt
```
Anybody know what's happening here!? I'm failing to understand the implications of this diff after reading that code section.

This sounds definitely fishy to me.

---------------------

Note: we applied the patch coming from the `w1.fi` official mailing list.
