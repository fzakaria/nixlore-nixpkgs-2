From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Thu, 19 Oct 2023 14:39:35 +0000
Message-ID: <257535.rc1365661017@nixpkgs.nixlore.dev>
In-Reply-To: <257535.rc1341745079@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.rc1341745079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1365661017
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/qmp.py b/nixos/lib/test-driver/test_driver/qmp.py
> @@ -0,0 +1,65 @@
> [...]
> +
> +    def _readmsg(self) -> Dict[str, Any]:
> +        line = self.reader.readline()
> +        return json.loads(line)
> +
> +    def _raise_unexpected_msg(self, msg: Dict[str, Any]) -> None:
> +        m = json.dumps(msg, sort_keys=True, indent=4)
> +        raise RuntimeError(f"Got unexpected qmp response: {m}")

I tried something, let me know how you like it.
