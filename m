From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:27:39 +0000
Message-ID: <193903.c1264366072@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264366072
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is definitely how it's supposed to work. the `buildVimPlugin` function should take a `name` attribute, it will prefix `name` with `vimPlugin-` and make that the `name` in the `drv`. 

You either pass both `pname` and `version` or just `name`. 

I think your change has to account for a vimPlugin not having a `pname` attribute. @teto
