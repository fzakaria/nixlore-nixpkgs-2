From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doas-sudo-shim: init at 0.1.1
Date: Wed, 12 Apr 2023 14:15:17 +0000
Message-ID: <224487.rc1164203406@nixpkgs.nixlore.dev>
In-Reply-To: <224487.rc1161180138@nixpkgs.nixlore.dev>
References: <224487@nixpkgs.nixlore.dev> <224487.rc1161180138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224487#discussion_r1164203406
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  passthru.tests = {
> +    helpTest = runCommand "${pname}-helpTest" {} ''
> +      ${doas-sudo-shim}/bin/sudo -h > $out
> +      grep -q "Execute a command as another user using doas(1)" $out
> +    '';
> +
> +    nixosTestWhoami = testers.nixosTest {

Done
