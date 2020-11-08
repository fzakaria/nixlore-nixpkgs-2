From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdi half working
Date: Sun, 08 Nov 2020 13:38:46 +0000
Message-ID: <102969.c723578590@nixpkgs.nixlore.dev>
In-Reply-To: <102969@nixpkgs.nixlore.dev>
References: <102969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102969#issuecomment-723578590
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say I've experienced either of these issues, but I'm running Ferdi 5.6.0-beta.2 locally, which might be making a difference:

```nix
self: super: 
{
  ferdi = super.ferdi.overrideAttrs (
    old: rec {
      version = "5.6.0-beta.2";
      name = "${old.pname}-${version}";
      src = super.fetchurl {
        url = "https://github.com/getferdi/ferdi/releases/download/${version}/ferdi_${version}_amd64.deb";
        sha256 = "0shd7p4v3dkkxzzdyi1zsh60330pxb7m0897lcr2367hr0a0j69s";
      };
    }
  );
}
```
I'd upgrade the package in nixpkgs to this version as I've previously been told that nixpkgs should stick to stable releases.
