From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: fix broken tests
Date: Thu, 11 Feb 2021 19:02:54 +0000
Message-ID: <112801.c777717786@nixpkgs.nixlore.dev>
In-Reply-To: <112801@nixpkgs.nixlore.dev>
References: <112801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112801#issuecomment-777717786
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: 

```diff
-        self.plugin['xep_0045'].join_muc('testMucRoom', 'cthon98')
+        self.plugin['xep_0045'].join_muc_wait('testMucRoom', 'cthon98')
```

and reverting the grep diff line 88 should do the trick.

[Edit]:hmm, `join_muc_wait` seems to wait indefinitely. There's something wrong.
