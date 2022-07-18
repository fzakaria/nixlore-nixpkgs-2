From: "mortenpi" <mortenpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin is broken
Date: Mon, 18 Jul 2022 21:44:10 +0000
Message-ID: <181960.c1188350165@nixpkgs.nixlore.dev>
In-Reply-To: <181960@nixpkgs.nixlore.dev>
References: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960#issuecomment-1188350165
X-GitHub-Login: mortenpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a hunch that this is the same as https://github.com/JuliaPackaging/Yggdrasil/issues/4046 maybe? In any case, a smaller MWE should be:

```julia
julia> using Pkg; Pkg.add("OpenSSH_jll")
julia> using OpenSSH_jll
julia> run(`$(ssh_keygen())`)
```

And this should fail due to not finding the `ssh-keygen` binary, e.g.:

```
ERROR: IOError: could not spawn setenv(`/home/.../.julia/artifacts/.../bin/ssh-keygen`, ...): no such file or directory (ENOENT)
```
