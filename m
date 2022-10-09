From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Sun, 09 Oct 2022 12:35:14 +0000
Message-ID: <194908.rc990783424@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.b00b083f3256@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.b00b083f3256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r990783424
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -12,27 +12,31 @@
> [...]
>  class UpdateFailedException(Exception):
>      pass
>  
>  def eprint(*args, **kwargs):
>      print(*args, file=sys.stderr, **kwargs)
>  
> -async def check_subprocess(*args, **kwargs):
> +async def check_subprocess_output(*args, **kwargs):

I would use `outputs` or `output_and_error` to distinguish it from `subprocess.check_call`, which might give people reading the code an incorrect expectation.
