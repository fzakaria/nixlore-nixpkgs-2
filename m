From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 10:45:22 +0000
Message-ID: <210685.c1383848585@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1383848585
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for another try! It seems like `julia2nix -f -o env.nix -- "IJulia"` is broken however piping to the file still works (i.e. I think "-o" is broken).

Additionally what is the intended way to loag a custom env
```julia
julia-bin.withPackages
  (ps: [ ps.Plots ] ++ (map fixpkgs
         (import ./env.nix {juliaPkgs = ps; inherit fetchurl; })))
```
does not seem to work as dependencies only in the env seem to be unavailable.
