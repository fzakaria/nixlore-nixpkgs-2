From: "maksbotan" <maksbotan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracy: init at 0.6.3
Date: Mon, 01 Jun 2020 12:44:31 +0000
Message-ID: <89292.rc433211879@nixpkgs.nixlore.dev>
In-Reply-To: <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
References: <89292@nixpkgs.nixlore.dev> <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89292#discussion_r433211879
X-GitHub-Login: maksbotan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name    = "tracy-${version}";
> +  version = "0.6.3";
> +
> +  buildInputs = [tbb gtk2 glfw pkgconfig];
> +
> +  buildPhase = ''
> +    make -C profiler/build/unix/ CFLAGS=-ltbb release

On macOS I get this error

```
In file included from ../../../server/TracyThreadCompress.cpp:3:
../../../server/TracyFileRead.hpp:42:20: error: aligned allocation function of type 'void *(unsigned long, enum std::align_val_t)' is only available on macOS 10.13 or newer
        return f ? new FileRead( f, fn ) : nullptr;
```

You need to add `-faligned-allocation` to `CFLAGS` (on the next line as well) to fix it.

See also #73744.
