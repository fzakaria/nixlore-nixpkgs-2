From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Tue, 14 Nov 2023 22:28:50 +0000
Message-ID: <253179.rc1393388035@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.dcb93f2776c3@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.dcb93f2776c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1393388035
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libstaden-read/package.nix b/pkgs/by-name/li/libstaden-read/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    longDescription = ''
> +    Libstaden-read is a library of file reading and writing code to provide a
> +    general purpose SAM/BAM/CRAM, trace file (and Experiment File) reading
> +    interface. Programmatically {S,B,CR}AM can be manipulated using the
> +    scram_*() API functions while DNA Chromatogram ("trace") files can be read
> +    using the read_reading() function.'';
> +    homepage = "https://staden.sourceforge.net";
> +    downloadPage = "https://github.com/jkbonfield/io_lib/releases";

TIL about [`downloadPage`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-downloadPage). You should also define `changelog` which is more popular (assuming you use `finalAttrs`).

```suggestion
    downloadPage = "https://github.com/jkbonfield/io_lib/releases";
    changelog = "https://github.com/jkbonfield/io_lib/blob/${finalAttrs.src.rev}/CHANGES";
```
