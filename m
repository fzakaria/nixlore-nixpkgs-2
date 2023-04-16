From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Sun, 16 Apr 2023 20:37:43 +0000
Message-ID: <194908.rc1168016670@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.b00b083f3256@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.b00b083f3256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1168016670
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -12,27 +12,31 @@
>  
>  class CalledProcessError(Exception):
>      process: asyncio.subprocess.Process
> +    stderr: Optional[bytes]

Is there a case where this can be `None`? It seems to me we are only setting it in the one place?

**Edit:** Never mind, it depends on the `stderr` argument passed to `create_subprocess_exec` https://docs.python.org/3/library/asyncio-subprocess.html#asyncio.subprocess.Process.communicate
