From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Fri, 06 Jan 2023 15:25:22 +0000
Message-ID: <208333.rc1063530576@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1059488315@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1059488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1063530576
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 ${pname} -t $out/bin/
> +    install -Dm 644 countries.txt -t $out/share/
> +    install -Dm 644 countries_iso31662.txt -t $out/share/
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath [
> +      coreutils

> It is unreasonable amounts of work to add those packages to all packages that require them.

If this is so much work, why do we do it this way for every shared object?

> The simpler and better to maintain solution is to add those packages on systems that do not ship them.

I agree it is simpler for nixpkgs, but it leads to heisen bugs and "works on my machine" issuues. I hit this exact issue with find and getopt recently, and it was incredibly confusing to the user. Furthermore, it undermined the "nix workes the same everywhere" promise they had been sold.

> PATH is only expanded in the user session. It would be even more confusing to have different core programs in different programs.

This is exactly requirement for how my corporate macbook works. There are system daemons and scripts that the company maintains, that use the built-in versions of find and other system tools. Then I have nix which runs things that expect both proprietary system utilities (launched) and nix dependencies (gnu find, not bsd find). I would expect being explicit is the only way to make this clear?

> Short: I am against hardcoding such core programs into packages, if other distros require them, add them to the nixos installation.

Can you elaborate on what you mean? Nixos is the one that works ootb, so I am unclear what "add[ing] them to nixos installation" does to resolve the issue, or do you mean the "nix install" should setup PATH to contain everything in stdenv?

> And PATH has a size limit. It cannot be expanded indefinitely and if every program adds the same or similar entries without deduping them some badly written programs will crash.

EDIT: should we even be using PATH at all then? it sounds like this i a foot gun waiting to happen. should we be pushing maintainers to patch relative and bare paths to absolute paths into all binary executions? this also sounds like something that `makeWrapper`, not the maintainer could help with.
