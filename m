From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 24 Sep 2021 22:03:15 +0000
Message-ID: <139354.c926942682@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-926942682
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed and removed a comment with a question in it:

```
    # TODO: should we symlink to the /run/opengl-driver path
    # or just straight symlink into the nvidia package since we know we're going to use it?
    environment.etc."etc/egl/egl_external_platform.d".source =
      # "/run/opengl-driver/share/egl/egl_external_platform.d/10_nvidia_wayland.json";
      "${nvidia_x11}/share/egl/egl_external_platform.d/10_nvidia_wayland.json";
```

in case someone thinks I made the wrong decision linking it directly into place.
