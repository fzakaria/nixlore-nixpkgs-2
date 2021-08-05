From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stderred: init
Date: Thu, 05 Aug 2021 14:55:19 +0000
Message-ID: <123152.rc683532629@nixpkgs.nixlore.dev>
In-Reply-To: <123152@nixpkgs.nixlore.dev>
References: <123152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123152#discussion_r683532629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/stderred/default.nix b/pkgs/tools/misc/stderred/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      from stdout. Basically it wraps text that goes to file with descriptor
> +      "2" with proper ANSI escape codes making text red.
> +      It's implemented as a shared library and doesn't require recompilation
> +      of existing binaries thanks to preload/insert feature of dynamic
> +      linkers.
> +    '';
> +
> +    license = licenses.mit;

```suggestion
    description = "stderr in red";
    longDescription = '' stderred hooks on write() and a family of stream
      functions (fwrite, fprintf, error...) from libc in order to colorize
      all stderr output that goes to terminal thus making it distinguishable
      from stdout. Basically it wraps text that goes to file with descriptor
      "2" with proper ANSI escape codes making text red.
      It's implemented as a shared library and doesn't require recompilation
      of existing binaries thanks to preload/insert feature of dynamic
      linkers.
    '';
    license = licenses.mit;
```
