From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vault-ssh-helper: init at 0.2.1, nixosTests.vault-ssh-helper: init
Date: Thu, 28 Sep 2023 09:31:30 +0000
Message-ID: <252973.rc1339820006@nixpkgs.nixlore.dev>
In-Reply-To: <252973.patch.8aba1d4c6003@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev> <252973.patch.8aba1d4c6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973#discussion_r1339820006
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault-ssh-helper/default.nix b/pkgs/tools/security/vault-ssh-helper/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    wrapProgram $out/bin/vault-ssh-helper \
> +      --prefix PATH ${lib.makeBinPath [ gawk glibc ]}
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests) vault-ssh-helper; };
> +
> +  meta = with lib; {
> +    description = "Vault SSH Agent is used to enable one time keys and passwords ";

`meta.description` should repeat the package name.
See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

How about

```suggestion
    description = "SSH agent to use one time keys and passwords with HashiCorp Vault";
```
