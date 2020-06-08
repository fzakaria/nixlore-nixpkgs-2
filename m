From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: fix rust cross-compile
Date: Mon, 08 Jun 2020 06:34:48 +0000
Message-ID: <89582.c640398694@nixpkgs.nixlore.dev>
In-Reply-To: <89582@nixpkgs.nixlore.dev>
References: <89582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89582#issuecomment-640398694
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i686 is 32bit and that’s where this patch leaves sjlj enabled. It only does not force enable sjlj on x86_64.
> 
> Right, what I meant is that this change trades one hard-coded config for another, and that there are similar reasons one might want to change the i686 config flags in a similar way. It seems like it'd be useful to be able to use something like `crossSystem.platform.gcc.exceptionHandler = "sjlj"` so that the seh/sjlj/dwarf alternatives can be selected where they're needed.

Fair. It's a bit orthogonal to this change. If you feel like making that change to make the exceptionHandler a parameter, I'm happy to support that.
