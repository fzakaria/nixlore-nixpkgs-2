From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.7.0 -> 0.8.0
Date: Tue, 04 Oct 2022 21:19:23 +0000
Message-ID: <189102.rc987339601@nixpkgs.nixlore.dev>
In-Reply-To: <189102.rc987337411@nixpkgs.nixlore.dev>
References: <189102@nixpkgs.nixlore.dev> <189102.rc987337411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189102#discussion_r987339601
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -1,17 +1,33 @@
> [...]
>  
> -  vendorSha256 = "sha256-T+URnRLumXFz48go9TN0Wha99T03OWGfDK7cQ+zKeRI=";
> +  vendorSha256 = "sha256-iTaZ5/0UrLJ3JE3FwQpvjKKrhqklG4n1WFTJhWfj/rI=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [ "-X github.com/robinovitch61/wander/cmd.Version=v${version}"
> +              "-X github.com/robinovitch61/wander/cmd.CommitSHA=${commitSHA}" ];

Also feel free (optional) to add a version test. To future proof for changes in upstream.

Adding the test is actually very simple, like this:

> { ... , testers }:
>
> passthru.tests.versionTest = testers.testVersion {
>                 package = wander;
> };
