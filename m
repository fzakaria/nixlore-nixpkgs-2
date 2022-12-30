From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Fri, 30 Dec 2022 18:33:53 +0000
Message-ID: <208333.rc1059488315@nixpkgs.nixlore.dev>
In-Reply-To: <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1059488315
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

We don't really need this on nixos. You can only create a system without coreutils by using lib.mkForce on environment.systemPackages and then most things will break https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L15
