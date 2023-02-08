From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Wed, 08 Feb 2023 12:12:20 +0000
Message-ID: <214840.c1422498651@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1422498651
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's way easier for discoverability

this could just be me, but "easier for discovery" seems like `pkgs.nextcloud`: everything lives in that one symbol.

> and doesn't change the semantics of the module.

to confirm, the "semantics of the module" that change could be as simple as a single character:

```diff
-    package = pkgs.nextcloud25;
+    package = pkgs.nextcloud.26;
```

also, the repo seems split on convention; most derivations seem to group symbols like, `pkgs.python` or `pkgs.terraform-providers`, but others do spray at the top level like `pkgs.terraform`/`pkgs.mkTerraform`.
