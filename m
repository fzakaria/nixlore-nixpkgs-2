From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.secrets of previous generations prevent to switch to new generation
Date: Fri, 20 May 2022 18:29:44 +0000
Message-ID: <114594.c1133195131@nixpkgs.nixlore.dev>
In-Reply-To: <114594@nixpkgs.nixlore.dev>
References: <114594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114594#issuecomment-1133195131
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix the issue for me, allowing nixos-rebuild. Though there appears to still be some other (unidentified) cruft left over.

    sudo mount -o remount,rw /nix/store
    sudo find /nix/store -type l -name "append-initrd-secrets" -exec mv {} {}.bak \;

Source: #101462
