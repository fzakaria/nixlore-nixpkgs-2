From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Thu, 19 Jan 2023 11:20:58 +0000
Message-ID: <211120.c1396822219@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1396822219
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am in the process of patching a bunch of shebangs in the dependency tree... I got more than a dozen that needed massaging but I am not sure it will help in the end...

there's some other issue and the /bin/sh issue is just a symptom of it

 
> > the file output for /bin/bash in bootstrap tools is
> > (coreutils is still from bootstrapTools at that stage)
> 
> Are you doing this on `armv7l` ?

There shouldn't be a difference


> > > But I do not have sandbox on.
> > 
> > 
> > That's not really supported for linux and some build failures are expected without the sandbox. Not sure if that is the root cause of this.
> 
> So you mean, using Nix not on NixOS one should always be using the sandbox option ?

the sandbox option is true for linux (when installed in multi-user mode) by default https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox

did you turn it off? if not then its on, if you did turn it off then turn it on
