From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Fri, 07 Oct 2022 09:59:06 +0000
Message-ID: <194908.rc989915161@nixpkgs.nixlore.dev>
In-Reply-To: <194908.patch.b00b083f3256@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.patch.b00b083f3256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r989915161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.py b/maintainers/scripts/update.py
> @@ -21,12 +21,14 @@ def eprint(*args, **kwargs):
> [...]
> -    Emulate check argument of subprocess.run function.
> +    Emulate check and capture_output arguments of subprocess.run function.
>      """
>      process = await asyncio.create_subprocess_exec(*args, **kwargs)
> -    returncode = await process.wait()
> +    # We need to use communicate() instead of wait(), as the OS pipe buffers
> +    # can fill up and cause a deadlock.
> +    process.stdout, process.stderr = await process.communicate()

This replaces existing properties of a different type, which will be confusing. Maybe change this function to return `(stdout, stderr)` tuple and rename it to `check_subprocess_outputs`?
