From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: add version test
Date: Tue, 20 Jun 2023 10:13:58 +0000
Message-ID: <238722.rc1235050182@nixpkgs.nixlore.dev>
In-Reply-To: <238722.patch.baa3beee5d15@nixpkgs.nixlore.dev>
References: <238722@nixpkgs.nixlore.dev> <238722.patch.baa3beee5d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238722#discussion_r1235050182
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -34,6 +42,11 @@ buildGoModule rec {
>        --zsh  <(${emulator} $out/bin/hugo completion zsh)
>    '';
> 
> +  passthru.tests.version = testers.testVersion {
> +    package = hugo;
> +    command = "hugo version";

```suggestion
    command = "hugo version";
    version = "v{version}";
```

From https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion

> `# The output needs to contain the 'version' string without any prefix or suffix.`
