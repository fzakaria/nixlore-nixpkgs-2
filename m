From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Sun, 25 Dec 2022 21:06:01 +0000
Message-ID: <161815.rc1056997967@nixpkgs.nixlore.dev>
In-Reply-To: <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1056997967
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -75,27 +76,45 @@ in
> [...]
> -          description = lib.mdDoc ''
> -            Database user name.
> -          '';
> -        };
> +        example = literalExpression ''
> +          settings = {
> +            SlurmctldHost = "control";
> +            nodeName = {

I understand that Nix attribute sets seem to be the obvious choice for Node lines, but it looks a bit overengineered to me. I usually copy+paste Node lines from the output of slurmd -C:

```
# /.../slurmd -C
NodeName=... CPUs=192 Boards=1 SocketsPerBoard=4 CoresPerSocket=24 ThreadsPerCore=2 RealMemory=772645
```

Is there a concrete advantage of having this split up and rewritten into an attribute set?
