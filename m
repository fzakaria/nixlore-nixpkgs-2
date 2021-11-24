From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk is broken on staging-next
Date: Wed, 24 Nov 2021 01:10:18 +0000
Message-ID: <147022.c977353441@nixpkgs.nixlore.dev>
In-Reply-To: <147022@nixpkgs.nixlore.dev>
References: <147022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147022#issuecomment-977353441
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone needs it, here is a quick patch:

```
  nixpkgs.overlays = [
    (self: super: {
      netatalk = super.netatalk.overrideAttrs (oldAttrs: { postInstall = ''''; });
    })
  ];
```
