From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Sun, 08 Jan 2023 01:45:18 +0000
Message-ID: <208333.rc1064069427@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1059488315@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1059488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1064069427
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

no, I am a big fan of this solution, as it has the simplixity of `--prefix PATH`, with the effect of `patchelf

EDIT: resolving this thread, since the currently implementation has fundamentally drifted, please unresolve or continue this thread elsewhere, as needed to tackle the core "do not wrap coreutils" comment if that is not sufficiently resolved
