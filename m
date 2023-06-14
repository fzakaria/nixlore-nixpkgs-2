From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 14 Jun 2023 06:28:42 +0000
Message-ID: <231951.rc1229077136@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1229077136
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/stub.nix b/pkgs/tools/system/lanzaboote/stub.nix
> @@ -0,0 +1,32 @@
> [...]
> +  RUSTFLAGS = "-Clinker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}ld.lld -Clinker-flavor=lld-link";
> +  # Necessary because otherwise we will get (useless) hardening options in front of
> +  # -flavor link which will break the whole command-line processing for the ld.lld linker.
> +  hardeningDisable = [ "all" ];
> +
> +  meta = with lib; {
> +    description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";
> +    homepage = "https://github.com/nix-community/lanzaboote";

```suggestion
    homepage = "https://github.com/nix-community/lanzaboote";
    maintainers = with lib.maintainers; [ raitobezarius nikstur ];
```
