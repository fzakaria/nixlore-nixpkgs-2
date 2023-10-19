From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Thu, 19 Oct 2023 14:41:01 +0000
Message-ID: <257535.rc1365664669@nixpkgs.nixlore.dev>
In-Reply-To: <257535.rc1341757477@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.rc1341757477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1365664669
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/qmp.py b/nixos/lib/test-driver/test_driver/qmp.py
> @@ -0,0 +1,65 @@
> [...]
> +    def __init__(self, sock: socket.socket) -> None:
> +        self.sock = sock
> +        self.pending_events: Queue[Dict[str, Any]] = Queue()
> +        self.reader = sock.makefile("r")
> +        self.writer = sock.makefile("w")
> +        hello = self._result()
> +        assert "QMP" in hello, f"Unexpected result: {hello}"
> +        self.send("qmp_capabilities")

I made more clear the format for the Greeting message, let me know if I did something wrong.
