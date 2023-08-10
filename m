From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 06:40:04 +0000
Message-ID: <248207.c1672643608@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1672643608
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IMO, when the withRLwrap option enabled, the binary should call something else to differentiate it from original bb. And we should always provide un-rlwraped bb as default same as upstream.
> 
> In my opinion no, it would be surprising to rename the binary and also this is an explicit option from the user, so if the user is enabling it they should know the consequences.
> 
> Remember the user can always add themselves the 2 binaries separately if they want, it is really easy to do with `runCommand` or something else to create a separate derivation.
> 
> I do think we may need a comment though explaining what this is used for and the known issues.

I don't think a warning or comment is enough this case. This is essentially introduced compatibilities issues and potential bugs not recommend by upstream. This is the same effect as packaging clj/clojure as the same clojure binary with an optional flag, which we normally wouldn't do. Also to quote some discussion regarding this on the clojurian slack #nix channel the other day.
![image](https://github.com/NixOS/nixpkgs/assets/115715554/62cf416c-8148-4f72-bc6c-8b9daaaf5946)
