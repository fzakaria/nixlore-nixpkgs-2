From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vault-ssh-helper: init at 0.2.1, nixosTests.vault-ssh-helper: init
Date: Thu, 28 Sep 2023 09:22:40 +0000
Message-ID: <252973.rc1339808148@nixpkgs.nixlore.dev>
In-Reply-To: <252973.patch.8aba1d4c6003@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev> <252973.patch.8aba1d4c6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973#discussion_r1339808148
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault-ssh-helper/default.nix b/pkgs/tools/security/vault-ssh-helper/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles makeWrapper ];
> +
> +  tags = [ "vault-ssh-helper" ];
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/hashicorp/vault-ssh-helper/sdk/version.GitCommit=${src.rev}"

`version.GitCommit` is only used when `version.VersionPrerelease != ""`.
Just a note, we can still keep it.

https://github.com/hashicorp/vault-ssh-helper/blob/v0.2.1/version.go#L20-L26
