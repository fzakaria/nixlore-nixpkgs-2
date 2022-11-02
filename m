From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Wed, 02 Nov 2022 18:43:35 +0000
Message-ID: <186570.c1301068011@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1301068011
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the information @jellespijker 

We need to be able to build in a sandbox which is isolated entirely from network access, and acquire all the dependencies ahead of time in a deterministic way.

Mixing acquiring dependencies and building is not possible in the nix model. For other build tools which work this way we usually resolve it by reading a lockfile of all the dependencies, and fetching those ahead of time. Conan doesn't seem to generate a lockfile or have a way to export the list of required downloads so we can perform them separately and reproducibly.

Without support for this in conan we have to build without conan.

All nix builds work this way, and turning off the sandbox is not an option for something included in nixpkgs.

If it's impossible to build properly redistributing an upstream binary build is something we can do, and sometimes do.  
In that case we would fetch a linux binary release you publish somewhere and then patch it to work under nix. Do you publish such binaries, and would that be an acceptable workaround?

edit: I don't think you're particularly doing anything wrong. I consider this to be a Conan issue rather than a Cura issue. Of course, it would still be nice if your upstream CMakeLists worked without Conan!
