From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 17:07:33 +0000
Message-ID: <211615.rc1082840190@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1082840190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
> @@ -0,0 +1,102 @@
> [...]
> +      ''
> +        substituteInPlace cupsfilters/ghostscript.c \
> +          --replace \
> +          'execvpe(filename, gsargv, envp);' \
> +          'extern char **environ; environ = envp; execvp(filename, gsargv);'
> +      ''
> +    }
> +    '';

```suggestion
    '' +
    # execvpe is a GNU extension
    lib.strings.optionalString (stdenv.hostPlatform.libc != "glibc") ''
      substituteInPlace cupsfilters/ghostscript.c \
        --replace \
       'execvpe(filename, gsargv, envp);' \
       'extern char **environ; environ = envp; execvp(filename, gsargv);'
    '';
```
We can make this a little simpler by not inlining. Should not change the build.
