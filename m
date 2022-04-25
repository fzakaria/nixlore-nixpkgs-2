From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: use soapysdr-with-plugins
Date: Mon, 25 Apr 2022 14:54:43 +0000
Message-ID: <170253.c1108682237@nixpkgs.nixlore.dev>
In-Reply-To: <170253@nixpkgs.nixlore.dev>
References: <170253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170253#issuecomment-1108682237
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for the patch. TBH, I prefer not to merge it as is, because it will add a lot of dependencies which not necessarily all users will want to have on their system, and disabling these extra deps will require recompiling GR. Reading this:

https://github.com/NixOS/nixpkgs/blob/79d81ff4a80deddca317e46faab31d9d6df88cd4/pkgs/applications/radio/soapysdr/default.nix#L38-L47

I conclude we can work out something here:

https://github.com/NixOS/nixpkgs/blob/79d81ff4a80deddca317e46faab31d9d6df88cd4/pkgs/applications/radio/gnuradio/wrapper.nix#L144-L157

As a start, could you please try without any modifications to nixpkgs to use `extraMakeWrapperArgs` with an override, and add to it something like this:

```nix
gnuradio.override {
  extraMakeWrapperArgs = [
    "--prefix" "SOAPY_SDR_PLUGIN_PATH" ":" extraPackagesSearchPath
  };
}
```

? `extraPackagesSearchPath` is defined as in `soapysdr/default.nix`.

The point is that we need to check whether the compilation of the unwrapped GR comes out differently depending on the existence of the plugins added here:

https://github.com/NixOS/nixpkgs/blob/79d81ff4a80deddca317e46faab31d9d6df88cd4/pkgs/applications/radio/soapysdr/default.nix#L39-L42

I have a feeling setting only `SOAPY_SDR_PLUGIN_PATH` will be enough.
