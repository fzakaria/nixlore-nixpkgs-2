From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat-matrix script cannot find `matrix_sso_helper` binary
Date: Sun, 23 May 2021 19:39:42 +0000
Message-ID: <124186.c846613844@nixpkgs.nixlore.dev>
In-Reply-To: <124186@nixpkgs.nixlore.dev>
References: <124186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124186#issuecomment-846613844
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I locally hacked an overlay that works by making the path to `matrix_sso_binary` static:
```
    (self: super: {
      weechatScripts.weechat-matrix = super.weechatScripts.weechat-matrix.overrideAttrs (oldAttrs: rec{
        postFixup = oldAttrs.postFixup + ''
          sed -i "s@\"matrix_sso_helper\"@\"$out/bin/matrix_sso_helper\"@" $out/lib/*/site-packages/matrix/server.py
        '';
      });
    })
```
