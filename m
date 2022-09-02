From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vapoursynth: fix darwin build
Date: Fri, 02 Sep 2022 12:51:16 +0000
Message-ID: <189446.c1235468562@nixpkgs.nixlore.dev>
In-Reply-To: <189446@nixpkgs.nixlore.dev>
References: <189446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189446#issuecomment-1235468562
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj oh, is this good enough?

Well, at least the core library is working.
You can try to see if the plugins machinery works by building something like this:
```
(vapoursynth.withPlugins [ ffms ])
```

If the editor is broken you can also try mpv, I guess it should be working on darwin.
Try this overlay:
```
(self: super: {
  mpv-unwrapped = super.mpv-unwrapped.override {
    vapoursynthSupport = true;
    vapoursynth = with self; vapoursynth.withPlugins
      [ vapoursynth-mvtools ffms ];
  };
})
```
You can then try a filter like [this one](https://gist.github.com/phiresky/4bfcfbbd05b3c2ed8645).
