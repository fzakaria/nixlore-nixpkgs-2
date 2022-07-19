From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin is broken
Date: Tue, 19 Jul 2022 00:34:26 +0000
Message-ID: <181960.c1188468664@nixpkgs.nixlore.dev>
In-Reply-To: <181960@nixpkgs.nixlore.dev>
References: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960#issuecomment-1188468664
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 18 Jul 2022, Morten Piibeleht wrote:
> 
> I have a hunch that this is the same as https://github.com/JuliaPackaging/Yggdrasil/issues/4046 maybe? In any case, a smaller MWE should be:
> 
> ```julia
> julia> using Pkg; Pkg.add("OpenSSH_jll")
> julia> using OpenSSH_jll
> julia> run(`$(ssh_keygen())`)
> ```
> 
> And this should fail due to not finding the `ssh-keygen` binary, e.g.:
> 
> ```
> ERROR: IOError: could not spawn setenv(`/home/.../.julia/artifacts/.../bin/ssh-keygen`, ...): no such file or directory (ENOENT)
> ```

Correct Morten, this is a known issue and as I pointed out over at the Yggdrasil issue that you linked [1]: We either need to patch Julia so that it will patch the interpreter for binaries brought in by BinaryBuilder upon intallation (akin to how rustp does it) or you need to patch them manually yourself. For the former, I have a clear idea of what it would look like, but lack the cycles to take a stab at it.

[1]: https://github.com/JuliaPackaging/Yggdrasil/issues/4046#issuecomment-992382322

Closing as known issue. Feel free to open a meta issue with a better title and description.
