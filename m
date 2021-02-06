From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sat, 06 Feb 2021 12:45:48 +0000
Message-ID: <112110.rc571431392@nixpkgs.nixlore.dev>
In-Reply-To: <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571431392
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ht-rust/default.nix b/pkgs/tools/networking/ht-rust/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "jT4Y6Yr3Cs2YPDSPNxTdIbyl6dP8v+HqG2zQJnPHvHA=";
> +  };
> +
> +  cargoSha256 = "sha256-GTH7rXbCWLl/R1xUdA5dYgx592rw5ITQuqDoNoXCL2g=";
> +
> +  cargoPatches = [
> +    # a patch file to change package & output binary name as "ht" conflicts with another package
> +    ./bin-rename.patch

Is it really necessary to patch the source?  Can you just move the resulting executable to a new name like this?
```nix
{
  postInstall = ''
    mv $out/bin/ht $out/bin/ht-rs
  '';
}
```
