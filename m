From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip fails to build on `aarch64-linux` for multiple reasons
Date: Tue, 31 May 2022 01:41:27 +0000
Message-ID: <162141.c1141584795@nixpkgs.nixlore.dev>
In-Reply-To: <162141@nixpkgs.nixlore.dev>
References: <162141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162141#issuecomment-1141584795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also got bit by this on a RaspberryPi 4 server upgrade to 22.05.

Did a bit of investigation, and came up with an overlay workaround (and hplip upgrade to 3.22.4) using a patch by the Debian crew:
```
   config = {
      nixpkgs.overlays = [ (self: super: {               
         hplip = super.hplip.overrideAttrs (old: {
            name = "hplip-3.22.4-patched";
            src = builtins.fetchurl "https://sourceforge.net/projects/hplip/files/hplip/3.22.4/hplip-3.22.4.tar.gz";
            patches = old.patches ++ [ 
               (builtins.fetchurl "https://sources.debian.org/data/main/h/hplip/3.22.4%2Bdfsg0-1/debian/patches/0028-Remove-ImageProcessor-binary-installs.patch")
            ];                                                                        
            nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.autoreconfHook ];
            postPatch = old.postPatch + ''
               echo 'AUTOMAKE_OPTIONS = foreign' >> Makefile.am
            '';
         });                                                                         
      })];
};
```

The meat of the issue comes down to the HP folks feeling the need to include their non-free x86/-64 'ImageProcessor' in the default build (even when the applicable ```./configure``` flag is specified). So the community consensus is hoping that HP will fix/revert this, but until then everyone's just patching it out.


@ttuegel Could this patch be added to the patch list (and likely update hplip to 3.22.4) ?

[Debian patch](https://sources.debian.org/patches/hplip/3.22.4+dfsg0-1/0028-Remove-ImageProcessor-binary-installs.patch/)
[Good overview of the issue](https://bugs.launchpad.net/hplip/+bug/1785230)
