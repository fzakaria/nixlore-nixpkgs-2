From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Wed, 16 Mar 2022 09:10:54 +0000
Message-ID: <164260.rc827778669@nixpkgs.nixlore.dev>
In-Reply-To: <164260.rc827432750@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.rc827432750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r827778669
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-ld.nix b/nixos/tests/nix-ld.nix
> @@ -0,0 +1,20 @@
> [...]
> +{
> +  name = "nix-ld";
> +  nodes.machine = { pkgs, ... }: {
> +    programs.nix-ld.enable = true;
> +    environment.systemPackages = [
> +      (pkgs.runCommand "patched-hello" {} ''
> +        install -D -m755 ${pkgs.hello}/bin/hello $out/bin/hello
> +        patchelf $out/bin/hello --set-interpreter ${pkgs.nix-ld.ldPath}

The hello package uses the correct ld-linux-x86-64.so.2 from it's glibc. We need to patch it back to use the global `/lib64/ld-linux-x86-64.so.2` in this nixos test so we can test that nix-ld actually works as intended.
