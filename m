From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sun, 28 Nov 2021 09:12:24 +0000
Message-ID: <144779.c981050392@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-981050392
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It replicates on 0.60.2. This should probably be addressed upstream. `ldconfig` is not returning an error, Popen returns an exception because the cross-compiled ldconfig is (attempted to be) executed. That won't work.

Doing something like this works:

```
  postPatch = ''
    substituteInPlace mesonbuild/minstall.py \
      --replace "'ldconfig'" "'${buildPackages.glibc}/bin/ldconfig'"
  '';
```

But is not really a nice solution, I think. Besides, I think we don't care (don't use/build) about that cache at all. Maybe we want to be able to disable this 'cache build' action as a whole?

I also tried adding glibc to propagatedNativeBuildInputs (and removing the line that removes the propagation file), but that didn't help. Presumably the cross-compiled ldconfig comes earlier in the PATH.

Thanks for looking into this.
