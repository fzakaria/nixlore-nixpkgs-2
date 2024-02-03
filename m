From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: 4.0.3 -> 4.0.4
Date: Sat, 03 Feb 2024 10:16:31 +0000
Message-ID: <259343.rc1477035892@nixpkgs.nixlore.dev>
In-Reply-To: <259343.rc1475495667@nixpkgs.nixlore.dev>
References: <259343@nixpkgs.nixlore.dev> <259343.rc1475495667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259343#discussion_r1477035892
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -67,6 +67,10 @@ python3Packages.buildPythonApplication rec {
>      runHook postCheck
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/soundconverter --prefix PYTHONPATH : "$PYTHONPATH"

Doesn't look like a wrapper:
```
 > file /nix/store/8j3w9jy82a6skdr0jhyzkrl2lx0h3wfw-soundconverter-4.0.4/bin/soundconverter    
/nix/store/8j3w9jy82a6skdr0jhyzkrl2lx0h3wfw-soundconverter-4.0.4/bin/soundconverter: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped
```
I guess it's a binary wrapper? How does one count number of wrappers?
