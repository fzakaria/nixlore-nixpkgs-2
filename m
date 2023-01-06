From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Fri, 06 Jan 2023 15:02:18 +0000
Message-ID: <208333.rc1063508244@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1059488315@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1059488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1063508244
X-GitHub-Login: SuperSandro2000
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

It is unreasonable amounts of work to add those packages to all packages that require them. The simpler and better to maintain solution for nixpkgs maintainers is to add those packages on systems that do not ship them.

We can't really test this and on updates changed, removed or added programs are not updated.
Also it is really annoying if programs prefix PATH with binaries and overwrite other system binaries which might be patched or contain wrappers, etc. This should be suffixed.

And PATH has a size limit. It cannot be expanded indefinitely and if every program adds the same or similar entries without deduping them some badly written programs will crash.

> I would also ask what users on those oses who need the builtin versions for system scripting, and gnu versions for nixpkgs do?

PATH is only expanded in the user session. It would be even more confusing to have different core programs in different programs.
For example if a terminal requires coreutils or bash for some integration scripts then this would be really confusing.

---

Short: I am against hardcoding core programs that are always installed on NixOS into packages, if other distros require them, add them to the nix profile.
