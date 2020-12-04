From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms: Doesn't compile with kernel >= 5.9
Date: Fri, 04 Dec 2020 15:46:40 +0000
Message-ID: <101040.c738856656@nixpkgs.nixlore.dev>
In-Reply-To: <101040@nixpkgs.nixlore.dev>
References: <101040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101040#issuecomment-738856656
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue today when trying to set `kernelPackages = pkgs.linuxPackages_latest;` in my `configuration.nix`.

Edit: I was able to fix the build by using @bagnaram's patch and putting this in my configuration.

```nix
  linuxPackages_patched = pkgs.linuxPackages_latest.extend (self: super: {
    broadcom_sta = super.broadcom_sta.overrideAttrs (oA: {
      patches = [ ./broadcom-sta-5.9.patch ] ++ oA.patches;
    });
  });
```
