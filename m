From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 11 Sep 2022 10:39:35 +0000
Message-ID: <186697.c1242936146@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1242936146
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> During the experiments, I became more and more convinced that quarto can only be used as a subpackage and that special environments are required for this. Maybe it would be a better idea to let it live as a part of a rstudio installation.

I would disagree with this approach, as Quarto is aiming to be used mostly language independent. I for example want to use Quarto with Julia exclusively and I am too fond of being bound to an IDE that doesn't support my language at all.

> Now it is able to find the python and R environments, but it can also not find the packages for jupyter.

I managed to solve this issue by installing jupyter through:
```nix
(let
  my-python-packages = python-packages: with python-packages; [
    jupyter
   ];
   python-with-my-packages = python3.withPackages my-python-packages;
    in
    python-with-my-packages)
```
I'm not *that* familiar with nix yet, but as far as I can tell, the `jupyter` package in nixpkgs is not added correctly to python path that quarto uses to search for it. 

I think it may be a more sensible approach to add jupyter as a subpackage to quarto.
