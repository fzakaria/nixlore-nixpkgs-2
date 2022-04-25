From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: use soapysdr-with-plugins
Date: Mon, 25 Apr 2022 16:53:39 +0000
Message-ID: <170253.c1108812251@nixpkgs.nixlore.dev>
In-Reply-To: <170253@nixpkgs.nixlore.dev>
References: <170253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170253#issuecomment-1108812251
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I misunderstood how GR is supposed to be used with `soapysdr`, thank you for taking the time to go into all the details.

> As a start, could you please try without any modifications to nixpkgs to use `extraMakeWrapperArgs` with an override, and add to it something like this:
> 
> ```nix
> gnuradio.override {
>   extraMakeWrapperArgs = [
>     "--prefix" "SOAPY_SDR_PLUGIN_PATH" ":" extraPackagesSearchPath
>   ];
> }
> ```
> ? `extraPackagesSearchPath` is defined as in `soapysdr/default.nix`.

I've tested setting `extraMakeWrapperArgs` similar to what you suggested and it works without needing to compile GR.

The only change needed for this to work is to add
```nix
inherit extraPackagesSearchPath;
```
in `soapysdr/default.nix`, so it can be referenced from outside. After that, the following works:

```nix
nixpkgs.overlays = [
  (
    self: super: with self; {
      soapysdr-with-plugins = soapysdr.override { extraPackages = [
        soapysdrplay
        soapyrtlsdr
        soapyremote
      ]; };
      gnuradio = super.gnuradio.override {
        extraMakeWrapperArgs = [
          "--prefix" "SOAPY_SDR_PLUGIN_PATH" ":" soapysdr-with-plugins.extraPackagesSearchPath
        ];
      };
    }
  )
];
```

I propose to make that change to `soapysdr/default.nix` and document this in the NixOS Wiki.
