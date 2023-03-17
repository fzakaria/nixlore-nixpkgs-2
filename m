From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gimpPlugins.resynthesizer: Mark as broken for GIMP without Python 2 support
Date: Fri, 17 Mar 2023 14:24:13 +0000
Message-ID: <221660.rc1140304706@nixpkgs.nixlore.dev>
In-Reply-To: <221660.patch.4b023832f841@nixpkgs.nixlore.dev>
References: <221660@nixpkgs.nixlore.dev> <221660.patch.4b023832f841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221660#discussion_r1140304706
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix

I think we can add something like this to the top of
https://github.com/jtojnar/nixpkgs/blob/gimp-break-python2/pkgs/applications/graphics/gimp/plugins/default.nix
```nix
# The plugin `resynthesizer` requires `gimp` with `python2`.
# See #221599. To enable this, specify explicitly:
# `gimp.override { withPython = true; };`
```
