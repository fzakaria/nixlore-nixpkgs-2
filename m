From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Sun, 14 Apr 2024 05:32:38 +0000
Message-ID: <233509.c2053915417@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-2053915417
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just followed the instructions in https://github.com/Eugeny/tabby/blob/master/HACKING.md:
> 
> * `yarn run build`
> * `yarn start`
>   and it works. Is the issue with Yarn that Nix requires the yarn commands to work without internet connection?

Yes — Nix builds everything with a sandbox by default and so derivations cannot access the internet. Additionally, the dependencies should be guarded by a hash so that we ensure the dependencies we're using are the same each time. I know how to do this with pnpm but absolutely no clue with Yarn monorepos (I do not use Yarn and I find it highly confusing), hence the need for a Yarn expert in packaging this.
