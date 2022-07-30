From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl and GLFW.jl fails to run due to missing libs (Julia)
Date: Sat, 30 Jul 2022 16:42:49 +0000
Message-ID: <182583.c1200249587@nixpkgs.nixlore.dev>
In-Reply-To: <182583@nixpkgs.nixlore.dev>
References: <182583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182583#issuecomment-1200249587
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the trick with `nix-ld` allowed me to use `Plots.jl` under NixOS, but it seems that GLFW.jl needs something more.

I can get the black window from your example shown when I run `julia` as:

    LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/run/opengl-driver/lib julia

However, I'm not sure whether it is safe to make this by default. I'd need to understand more about how Julia loads shared libraries to its address space.
