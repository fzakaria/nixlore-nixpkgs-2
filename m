From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GLMakie.jl and GLFW.jl fails to run due to missing libs (Julia)
Date: Sun, 31 Jul 2022 08:29:08 +0000
Message-ID: <182583.c1200377503@nixpkgs.nixlore.dev>
In-Reply-To: <182583@nixpkgs.nixlore.dev>
References: <182583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182583#issuecomment-1200377503
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up with the following wrapper (see [here](https://github.com/wentasah/nix-conf/blob/9981b24de36a320bbb344b795230e14f9ccae016/pkgs/julia-wrapper/default.nix)):
```nix
writeShellScriptBin "julia" ''
  # Set variables for nix-ld
  export NIX_LD=${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2
  export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}/run/opengl-driver/lib"
  exec ${julia}/bin/julia "$@"
''
```
For some reason, the libraries and their locations in `NIX_LD_LIBRARY_PATH` variable are no longer needed. Perhaps, newer Julia versions already contain those libraries and Julia can find them well. However, `NIX_LD` is still needed for Plots.jl. I don't fully understand why, but it works.
