From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Fri, 07 Oct 2022 14:57:23 +0000
Message-ID: <194908.rc990182802@nixpkgs.nixlore.dev>
In-Reply-To: <194908.rc989915161@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.rc989915161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r990182802
X-GitHub-Login: Enzime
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

Updated :+1:
