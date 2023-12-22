From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Fri, 22 Dec 2023 20:33:14 +0000
Message-ID: <164064.c1868051537@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1868051537
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, turns out CSM also interferes with SecureBoot among other features, so it was decided to just remove CSM support from OVMFFull in commit acde5fd.  

Now I'm just using this for a Win11 guest with vfio passthrough of an nvidia gpu:

```nix
qemu = {
  ovmf = {
    enable = true;
    packages = [ pkgs.OVMFFull.fd ];
  };
  swtpm.enable = true;
}
```

I think we can close this issue since you now have to explicitly enable CSM support in an override to create the conditions for the hang.
