From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Tue, 11 Apr 2023 21:52:04 +0000
Message-ID: <224487.rc1163367607@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180152@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1163367607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +        --prefix PATH : ${lib.makeBinPath [ bash coreutils gawk glibc util-linux ]}
> +    '';
> +
> +  passthru.tests = {
> +    helpTest = runCommand "${pname}-helpTest" {} ''
> +      ${doas-sudo-shim}/bin/sudo -h > $out
> +      grep -q "Execute a command as another user using doas(1)" $out
> +    '';

> Since due to lack of suid, I can't test the main functionality

We can do this in a nixos vm with security.wrappers.
