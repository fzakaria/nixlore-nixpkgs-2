From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: about:crashes don't work
Date: Fri, 15 Jan 2021 16:21:31 +0000
Message-ID: <107889.c761039338@nixpkgs.nixlore.dev>
In-Reply-To: <107889@nixpkgs.nixlore.dev>
References: <107889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107889#issuecomment-761039338
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to open a discussion about that.

Since it crashed again, i tried with a workaround:

```
  environment.systemPackages = with pkgs; [
    chromium
    (firefox.override {
      crashreporterSupport = true;
    })
 ];
```

rebuild fails with this error. i guess it's due to the structure of the firefox packaging. the option is in the `firefox/common.nix` while the package is defined in `firefox/packages.nix`

`error: 'wrapper' at /nix/store/m3a0x22ndfbgs53ml0isvlsrsmbqxvzg-nixos-20.09.2618.352481146d8/nixos/pkgs/applications/networking/browsers/firefox/wrapper.nix:23:5 called with unexpected argument 'crashreporterSupport', at /nix/store/m3a0x22ndfbgs53ml0isvlsrsmbqxvzg-nixos-20.09.2618.352481146d8/nixos/lib/customisation.nix:69:16`

any idea?
