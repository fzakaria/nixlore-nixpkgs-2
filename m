From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Wed, 11 Nov 2020 13:08:32 +0000
Message-ID: <103288.c725413648@nixpkgs.nixlore.dev>
In-Reply-To: <103288@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#issuecomment-725413648
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar The more I think about it the lesser I am convinced that maintaining a separate `glimpsePlugins` set is reasonable atm. The duplication of efforts is already observable. Also I'm not convinced that we'll see glimpse-exclusive or gimp-exclusive plugins anytime in the near future.

Maybe `gimpPlugins` could globally expose an overridable function similar to `pluginDerivation` with an optional argument to the gimp/glimpse package? So in `glimpsePlugins` we could say something like

```nix
{
  # simple case for just swapping gimp with glimpse
  gap = gimpPlugins.gap.override { gimpPackage = glimpse; };

  # complex case where overriding makes no sense and an entirely new plugin is constructed.
  fourier = gimpPlugins.buildGimpPlugin {
    pname = "fourier";
    version = "0.4.3";
    gimpPackage = glimpse;
    postPatch = ...;
  };
}
```

Another way could be to keep `gimpPlugins` as it is and use `overrideAttrs` for every `gimpPlugin`, but I guess that could turn out messy.

What do you think? I have not much insight into this topic, so I guessed I'd ask you first before trying to implement it.
