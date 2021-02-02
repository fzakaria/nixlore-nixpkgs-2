From: "junyi-hou" <junyi-hou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an authentication plugin to cyrus sasl for XOAUTH2
Date: Tue, 02 Feb 2021 18:23:30 +0000
Message-ID: <108480.c771865124@nixpkgs.nixlore.dev>
In-Reply-To: <108480@nixpkgs.nixlore.dev>
References: <108480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108480#issuecomment-771865124
X-GitHub-Login: junyi-hou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I use the following hack to get `xoauth2` plugin working for now:
1. build a copy of `cyrus_sasl` since it is a dependency of `xoauth2` plugin
2. build`xoauth2` plugin (I use [robn's sasl2-oauth plugin](https://github.com/robn/sasl2-oauth))
3. add an overlay of `cyrus_sasl` with `xoauth2` libraries symlinking to `${cyruss_sasl}/lib/sasl2`:
```
self: super:
{
  cyrus_sasl = super.cyrus_sasl.overrideAttrs (div: rec {
    postInstall = ''
      for lib in ${oauth2Lib}/lib/sasl2/*; do
        ln -sf $lib $out/lib/sasl2/
      done
    '';
  });
}
```

This hack is not ideal (has to build a separate `cyrus_sasl` just for building `xoauth2` library). But it gets the job done.
