From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 08:13:55 +0000
Message-ID: <149731.rc765525969@nixpkgs.nixlore.dev>
In-Reply-To: <149731.rc765348141@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.rc765348141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765525969
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +def openELF(path):
> +    stream = open(path, "rb")
> +    try:
> +        elf = ELFFile(stream)
> +        elf.filename = path
> +        yield elf
> +    finally:
> +        stream.close()

Yes, I wanted this to be way more powerful, but it falled short.
