From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix cross compilation
Date: Wed, 21 Sep 2022 12:21:50 +0000
Message-ID: <192167.c1253630825@nixpkgs.nixlore.dev>
In-Reply-To: <192167@nixpkgs.nixlore.dev>
References: <192167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192167#issuecomment-1253630825
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It fails with
> 
> ```
> k3s-aarch64-unknown-linux-gnu> + go generate
> k3s-aarch64-unknown-linux-gnu> fork/exec /build/go-build85904668/b001/exe/main: exec format error
> k3s-aarch64-unknown-linux-gnu> main.go:1: running "go": exit status 1
> ```
> 
> Maybe you have binfmt_misc configured to emulate aarch64-linux?

Yes, you are correct. On disabling, I was able to replicate that:

![image](https://user-images.githubusercontent.com/5861043/191502328-905a6294-de1d-472d-961c-93fb55f3ed65.png)
