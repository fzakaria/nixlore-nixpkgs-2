From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwatch: 0.3.6 -> 0.3.7
Date: Thu, 07 Jul 2022 11:52:59 +0000
Message-ID: <180268.c1177487926@nixpkgs.nixlore.dev>
In-Reply-To: <180268@nixpkgs.nixlore.dev>
References: <180268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180268#issuecomment-1177487926
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the input, @superherointj. Will have a look later today. About the completion, I'll probably need support.

Examples: https://github.com/NixOS/nixpkgs/search?q=installShellCompletion
You just have to reference the shell files (which I already linked!). Then, you enable the package for you and test if auto completion is working. It is simple.
```
  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    installShellCompletion --cmd xxx \
         --bash <($out/bin/xxx completion bash) \
         --fish <($out/bin/xxx completion fish) \
         --zsh <($out/bin/xxx completion zsh)
  '';
```
(Replace `xxx`)
