From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Wed, 03 May 2023 10:34:37 +0000
Message-ID: <227914.c1532798998@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#issuecomment-1532798998
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is now at a place where I'm personally happy with it! 

Here's the shiny dependency graph as it currently sits :heart_eyes: 

----

```
nix-store --query --graph $(nix-instantiate --system i686-linux . -A minimal-bootstrap.tinycc-mes)
```

![minimal-bootstrap dependency graph](https://user-images.githubusercontent.com/13267947/235883785-9b4aabde-e5be-4102-a0e1-b7e049b62819.png)
