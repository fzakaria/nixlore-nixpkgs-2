From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: allow bigger kernels to boot on raspberry pi
Date: Sun, 10 Jan 2021 22:16:31 +0000
Message-ID: <108975.c757553451@nixpkgs.nixlore.dev>
In-Reply-To: <108975@nixpkgs.nixlore.dev>
References: <108975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108975#issuecomment-757553451
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for being at risk of abusing your care for the commons, but I'm trying to use this PR as an overlay and I seem [unable to get it to work](https://github.com/nrdxp/nixflk/pull/73/files#diff-248955e8e79c9098356d0975a1f9249e2c12350643a1de6aa3ac172a075bcbaf)...
> 
> I tried setting it `buildUboot` and what not...
> 
> Is there an easy way I'm just not seeing?

Try this:

```
final: prev: {
  ubootRaspberryPi3_64bit = prev.ubootRaspberryPi3_64bit.overrideAttrs (o: { patches = [ ../pkgs/misc/uboot/0001-configs-rpi-allow-for-bigger-kernels.patch ]; });
}
```
