From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 12 Sep 2023 08:13:12 +0000
Message-ID: <225513.c1715222466@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1715222466
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some progress so I'll just write down my findings so far. From asking on the Matrix channel, I got a hint to look at `libglvnd`, which is "a vendor-neutral dispatch layer for arbitrating OpenGL API calls."

The Nixpkgs version of `libglvnd` is patched to know about the `/run/opengl-driver` folders. (In fact using the `addOpenGLRunpath` setup hook you mentioned.)

The Julia dependencies go

```
TempestSDR -> GLMakie -> GLFW -> GLFW_jll -> Libglvnd_jll
```

And if you look at a `Libglvnd_jll` release, it contains essentially the same `.so` files as Nixpkgs `libglvnd`. (It also contains the headers, which the Nix version doesn't. Hopefully that doesn't present a problem.)

So, I guess we're back to the question of overriding artifacts so that we can replace the Julia-provided artifacts with the Nixpkgs ones. For this use-case, it seems the best API might be to provide a map of `(package UUID, artifact name) -> overridden path`. So then we can pass `("7e76a0d4-f3c7-5321-8279-8d96eeed0f29", "Libglvnd") -> /nix/store/...libglvnd-1.6.0`. If we apply this override at the `artifactsNix` stage of the build process, there will be no downloading of the unnecessary artifacts, which is good.
