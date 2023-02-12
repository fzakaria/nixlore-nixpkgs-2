From: "DorZion" <DorZion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Sun, 12 Feb 2023 19:10:53 +0000
Message-ID: <214799.c1427109660@nixpkgs.nixlore.dev>
In-Reply-To: <214799@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#issuecomment-1427109660
X-GitHub-Login: DorZion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb I was able to use `NvFBC` and `nvenc` by using the following `postFixup` script:

```nix
{ makeWarpper, ... }:
{
# everything else

postFixup = ''
      wrapProgram $out/bin/sunshine \
        --set LD_LIBRARY_PATH ${vulkan-loader}/lib/
    '';

# meta = ...
}
```

I'm not sure that's the best practice for this case, but I wasn't able to make `patchelf` or `autoPatchelf` to add `libvulkan` to sunshine executable's rpath.
I assume `patchelf` itself doesn't understand that sunshine needs `libvulkan`. You can see it by running `patchelf --print-needed $pathToSunshine`.
