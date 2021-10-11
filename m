From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swtpm not in PATH for libvirtd
Date: Mon, 11 Oct 2021 04:19:14 +0000
Message-ID: <141224.c939667989@nixpkgs.nixlore.dev>
In-Reply-To: <141224@nixpkgs.nixlore.dev>
References: <141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141224#issuecomment-939667989
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
swtpm_mod = pkgs-unstable.swtpm.overrideAttrs (oldAttrs: rec {
    postInstall = ''
      substituteInPlace $out/etc/swtpm-localca.conf --replace $out ""
    '';
  });
```
along with the other changes I mentioned gets a TPM into my VM. Windows does not recognize it, but supposedly this is fixed with a newer OVMF (202105) according to (https://bugs.gentoo.org/798777)

(note that this will not work with 21.05 swtpm as the updated unstable swtpm does not have a postInstall, while the one in 21.05 does, and it must be appended instead)
