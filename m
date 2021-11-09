From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc: don't produce non-free binaries by default
Date: Tue, 09 Nov 2021 22:31:37 +0000
Message-ID: <145072.rc746097535@nixpkgs.nixlore.dev>
In-Reply-To: <145072.rc744753177@nixpkgs.nixlore.dev>
References: <145072@nixpkgs.nixlore.dev> <145072.rc744753177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145072#discussion_r746097535
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc/default.nix b/pkgs/tools/networking/vpnc/default.nix
> @@ -20,22 +24,22 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
>    preConfigure = ''
> -    sed -i 's|^#OPENSSL|OPENSSL|g' Makefile
> -
>      substituteInPlace "vpnc-script" \
>        --replace "which" "type -P" \
>        --replace "awk" "${gawk}/bin/awk" \

I dunno — this is mostly about setting paths to runtime dependencies, which is what the configure phase is all about.  To me, the patch phase is more about making changes that aren't just setting paths to dependencies.

But I don't think it matters very much, especially because I'd like to replace this with the maintained fork at some point in the future, which doesn't require any of these changes (I think).

So, I don't mind much either way — if you still think it should be `postPatch`, I'll change it toto `postPatch`.
