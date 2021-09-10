From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: patch path of pkill binary
Date: Fri, 10 Sep 2021 12:10:31 +0000
Message-ID: <137264.c916857095@nixpkgs.nixlore.dev>
In-Reply-To: <137264@nixpkgs.nixlore.dev>
References: <137264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137264#issuecomment-916857095
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[yuka@mari:~]$ nix-shell -p yubikey-manager

[nix-shell:~]$ echo $PYTHONPATH
/nix/store/5s6glfc0lmh5386fdip0p73vkawjfdmd-python3.9-yubikey-manager-4.0.5/lib/python3.9/site-packages:/nix/store/75m3xfinlzjzapyjww0l8mh149mscpm6-python3.9-click-8.0.1/lib/python3.9/site-packages:/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/site-packages:/nix/store/facvi78m4qsa80k836hgl4wbsx17qwwn-python3.9-packaging-20.9/lib/python3.9/site-packages:/nix/store/50ikfzzisjnk9kai7yq72likxmqr1dhl-python3.9-pyparsing-2.4.7/lib/python3.9/site-packages:/nix/store/ypvgpnbplij3riy1i9vb0s9w7ldzdbsf-python3.9-six-1.16.0/lib/python3.9/site-packages:/nix/store/p7qhdpa9bf1p538xwrplvj7pvqvbh9kg-python3.9-pycparser-2.20/lib/python3.9/site-packages:/nix/store/lxigrwzrkz3wk2j06fakslf6zavwddhc-python3.9-cffi-1.14.6/lib/python3.9/site-packages:/nix/store/yvl0gj8ky5ww9yvl5jc4iii8fq2l18ph-python3.9-cryptography-3.4.7/lib/python3.9/site-packages:/nix/store/2h96i18sa5dg9hb4ywb018m7l53dc2a0-python3.9-pyscard-2.0.1/lib/python3.9/site-packages:/nix/store/ch2a1jx449r7d3zmjmm4p7zj42m8as6h-python3.9-pyusb-1.2.1/lib/python3.9/site-packages:/nix/store/8i4l8x8z4y5kjqb2r6jyw7bglid1q025-python3.9-pyasn1-0.4.8/lib/python3.9/site-packages:/nix/store/vcpsni7lh26cgy3mrpdm1x5fljfyfiaw-python3.9-idna-3.2/lib/python3.9/site-packages:/nix/store/d5w6lr316pfq2x10g2m7l7j49amvya70-python3.9-pyopenssl-20.0.1/lib/python3.9/site-packages:/nix/store/3975hxpjb8xfws31pqfk1jy00cpjmwh6-python3.9-fido2-0.9.1/lib/python3.9/site-packages

[nix-shell:~]$ nix run -f "https://github.com/yu-re-ka/nixpkgs/archive/feature/yubikey-manager.tar.gz" yubikey-manager

[...]
```

Now PYTHONPATH is still set to the first version of ykman and the new version of ykman is getting confused by that
Of course this shouldn't happen, but it's not related to the changes in this PR.
