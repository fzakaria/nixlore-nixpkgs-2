From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink: init at 1.0.0
Date: Fri, 02 Jun 2023 19:07:01 +0000
Message-ID: <226381.rc1214724620@nixpkgs.nixlore.dev>
In-Reply-To: <226381.patch.d9ab7b1b652d@nixpkgs.nixlore.dev>
References: <226381@nixpkgs.nixlore.dev> <226381.patch.d9ab7b1b652d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226381#discussion_r1214724620
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/blink/default.nix b/pkgs/applications/emulators/blink/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # 'make check' requires internet connection
> +  doCheck = true;
> +  checkPhase = ''
> +    make test
> +  '';
> +
> +  meta = {
> +    description = "Tiniest x86-64-linux emulator";

```suggestion
    description = "Tiniest x86-64-linux emulator";
    longDescription = ''
      blink is a virtual machine that runs x86-64-linux programs on different operating systems and hardware architectures. It's designed to do the same thing as the qemu-x86_64 command, except that
      - blink is much smaller in size than qemu-x86_64
      - blink will run your Linux binaries on any POSIX platform, whereas qemu-x86_64 only supports Linux
      - blink goes 2x faster than qemu-x86_64 on some benchmarks, such as SSE integer / floating point math. Blink is also faster at running ephemeral programs such as compilers
    '';
```
