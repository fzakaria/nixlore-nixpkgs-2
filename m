From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/setup-etc.pl: Cleanup setup-etc.pl
Date: Sun, 17 Apr 2022 11:35:06 +0000
Message-ID: <167863.c1100858187@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863#issuecomment-1100858187
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there!
> 
> I've had a look and added some suggestions and comments to the code
> 
> In general:
> 
>     * Have a look at libraries like `File::Spec` that will help with handling paths correctly, avoiding unnecessary slashes, with for instance `my $path = File::Spec->catfile( $foo, "bar",  $file );` rather than `my $path = "$foo/bar/$file";`
> 
>     * And `File::Slurp` that has nice functions for reading and writing directories and files, and will fatal on errors by default.

Do we really need `catfile`? This is NixOS only anyway, right? So the slashes should be fine in my opinion. Is there a good reason for using `catfile` here?
