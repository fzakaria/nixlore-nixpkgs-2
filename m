From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 21:39:42 +0000
Message-ID: <125418.rc645143783@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.c4c1647b08eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645143783
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/logger.py b/nixos/lib/test-driver/lib/logger.py
> @@ -0,0 +1,102 @@
> [...]
> +        self.xml.startElement("logfile", attrs={})
> +
> +    def release(self) -> None:
> +        self.xml.endElement("logfile")
> +        self.xml.endDocument()
> +        self.logfile_handle.close()
> +
> +    def _sanitise(self, message: str) -> str:

doesn't need to be an instance method, can be a standalone method
