From: "OliverEvans96" <OliverEvans96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Thu, 28 Apr 2022 01:15:06 +0000
Message-ID: <158005.c1111632423@nixpkgs.nixlore.dev>
In-Reply-To: <158005@nixpkgs.nixlore.dev>
References: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005#issuecomment-1111632423
X-GitHub-Login: OliverEvans96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although disabling sandboxing doesn't seem like a good long-term solution, in the meantime, I've wrapped `nyxt` in my personal NixOS config to set the env var at runtime without writing it explicitly at the terminal each time.

```nix
let
  nyxt = pkgs-unstable.nyxt.overrideAttrs (oldAttrs: {
    postFixup = ''
      wrapProgram $out/bin/nyxt \
        --set-default WEBKIT_FORCE_SANDBOX 0
    '';
  });
in {
  environment.systemPackages = [ nyxt ];
}
```
