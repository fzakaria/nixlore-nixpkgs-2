From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Sun, 10 Jul 2022 11:38:22 +0000
Message-ID: <179893.c1179711458@nixpkgs.nixlore.dev>
In-Reply-To: <179893@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#issuecomment-1179711458
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zendo radioboat has shell completion. Please add it. Something like:
```
  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    installShellCompletion --cmd radioboat \
      --bash <($out/bin/radioboat completion bash) \
      --fish <($out/bin/radioboat completion fish) \
      --zsh <($out/bin/radioboat completion zsh)
  '';
```
Also add a test for version or simple test --help. Something like:
```
{ /.../, testers, radioboat }:

/.../
  passthru.tests.version = testers.testVersion {
    package = radioboat;
    command = "radioboat version";
    version = version;
  };
```
(To test: `nix build .#radioboat.passthru.tests.version`)
