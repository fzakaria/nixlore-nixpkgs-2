From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Thu, 19 Oct 2023 14:39:29 +0000
Message-ID: <257535.rc1365660640@nixpkgs.nixlore.dev>
In-Reply-To: <257535.rc1341747470@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.rc1341747470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1365660640
X-GitHub-Login: RaitoBezarius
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

I tried something, let me know how you like it.
