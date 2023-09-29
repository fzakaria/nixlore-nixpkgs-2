From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Fri, 29 Sep 2023 19:58:08 +0000
Message-ID: <257535.rc1341747470@nixpkgs.nixlore.dev>
In-Reply-To: <257535.patch.f94876a65cb5@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.patch.f94876a65cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1341747470
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/qmp.py b/nixos/lib/test-driver/test_driver/qmp.py
> @@ -0,0 +1,65 @@
> [...]
> +
> +    def events(self) -> Iterator[Dict[str, Any]]:
> +        while not self.pending_events.empty():
> +            yield self.pending_events.get()
> +
> +        res = self._readmsg()
> +
> +        if "event" not in res:

it seems unfortunate that we have two different codepaths that use the _readmsg function.

Can this please be refactored in a way that there is a function that for example shakes the tree for new outputs, that is the only one which implements knowledge about what kind of keys can be expected in the QMP message outputs, and then have that be called from all the others?
