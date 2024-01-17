From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunar-archive-plugin: no xarchiver.tap
Date: Wed, 17 Jan 2024 08:18:57 +0000
Message-ID: <248192.c1895306874@nixpkgs.nixlore.dev>
In-Reply-To: <248192@nixpkgs.nixlore.dev>
References: <248192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248192#issuecomment-1895306874
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For others with the same problem, that workaround did not work for me, but after tweaking it a bit, it did:

```nix
(self: super: {
  xarchiver = super.xarchiver.overrideAttrs (old: {
    postInstall = ''
      rm -rf $out/libexec
    '';
  });

  xfce = super.xfce.overrideScope (xself: xsuper: {
    thunar-archive-plugin = xsuper.thunar-archive-plugin.overrideAttrs (old: {
      postInstall = ''
        cp ${super.xarchiver}/libexec/thunar-archive-plugin/* $out/libexec/thunar-archive-plugin/
      '';
    });
  });
})
```
