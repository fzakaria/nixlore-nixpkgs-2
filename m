From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Thu, 13 Aug 2020 00:02:29 +0000
Message-ID: <91930.c673167892@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-673167892
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry getting a little off topic here. I mainly mention it to suggest that our efforts in Julia that start from scratch Can learn from these issues. I’m not too familiar with the new binary builder, but BinDeps.jl was quite nice in that it would first search for libraries before attempting to install. See this issue for some context: https://github.com/JuliaPackaging/BinDeps.jl/pull/115. Note that a core Julia dev gave a pretty great endorsement on Nix (albeit back in 2014): https://github.com/JuliaPackaging/BinDeps.jl/pull/115#issuecomment-63059480.

I think it might be most productive to do this development outside of nixpkgs, and do it in Julia to hook in with nixpkgs as needed. That way users could seamlessly use Pkg in Julia. I’d love to `]add Flux` and have it just work instead of the current hack that I wrote that a lot of people seem to be using (https://github.com/NixOS/nixpkgs/issues/70536#issuecomment-539146690)
