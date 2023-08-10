From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 09:57:34 +0000
Message-ID: <248207.c1672920955@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1672920955
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `rlwrap bb` and bb are two different things, the example I gave in original #246839 already demonstrate the potential issue it may cause. Just because your `alias bb=rlwrap bb` use case hasn't cause issue is just pure luck since your aliased bb broke the contract defined by upstream and what everybody else uses as bb. All the bb scripts ships by others assume bb=bb, not some alias.
> 
> Or maybe I know the difference between a script and interactive usage, and use the proper babashka when writing scripts. You can still do so in how the repository is organized right now, because we still have `babashka-unwrapped` and using this with `nix` is really easy:
> 
> ```
> #!/usr/bin/env nix-shell
> #!nix-shell -p babashka-unwrapped -i bb
> ```
> 
> > Thats fine, I don't mind enabling that to default.
> 
> I will leave the decision to @jlesquembre on how he prefer to handle the situation, I am fine either way:
> 
>     * Leaving on as default and having 2 binaries
> 
>     * Leaving off as default and having 1 binary

You know the difference but how would you use both in the same shell? You still need one defined as alias under **different** name.

Also as a script author, when you distribute scripts like `bb tasks | bb -io '(->> *input* (drop 2) (map #(-> % (str/split #" ") first)))'`  to people, you want to explain people to use bb without rlwrap every-time?
