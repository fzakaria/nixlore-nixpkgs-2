From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.7.0 -> 0.8.0
Date: Wed, 05 Oct 2022 17:20:42 +0000
Message-ID: <189102.rc988166521@nixpkgs.nixlore.dev>
In-Reply-To: <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
References: <189102@nixpkgs.nixlore.dev> <189102.patch.f550503e68b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189102#discussion_r988166521
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -1,17 +1,40 @@
> [...]
> +      --fish <($out/bin/wander completion fish) \
> +      --bash <($out/bin/wander completion bash) \
> +      --zsh <($out/bin/wander completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = wander;
> +    command = "wander --version";

To test version, run:
> nix build .#wander.passthru.tests.version

It is failing...

```suggestion
    command = "wander --version";
    version = "v${version}";
```
