From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk patch backports
Date: Thu, 19 May 2022 17:57:40 +0000
Message-ID: <172925.c1132017453@nixpkgs.nixlore.dev>
In-Reply-To: <172925@nixpkgs.nixlore.dev>
References: <172925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172925#issuecomment-1132017453
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the commit 5d15a099b94be16ee619053ed6bcbddefd561a19 broke staging-next gtk4 builds with the following error:

```
unpacking sources
unpacking source archive /nix/store/s5d4w28f6an5kc7ddaiszs03qpjb9qkc-gtk-4.6.4.tar.xz
source root is gtk-4.6.4
setting SOURCE_DATE_EPOCH to timestamp 1652464903 of file gtk-4.6.4/gtk/theme/Default/Default-hc-dark.css
patching sources
applying patch /nix/store/9kb4143hg292rihq15pjly3m2xgvq1f9-ae0166973795e750f08b89f9f0ef974d7ac48bc7.patch
patching file gtk/gtkboxlayout.c
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
3 out of 3 hunks ignored -- saving rejects to file gtk/gtkboxlayout.c.rej
```

Probably because gtk 4.6.4 was released in between, causing this patch not to apply anymore.
