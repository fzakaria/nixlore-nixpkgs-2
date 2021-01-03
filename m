From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solanum: use older autoreconfHook & support parallel building
Date: Sun, 03 Jan 2021 17:34:22 +0000
Message-ID: <108330.c753650573@nixpkgs.nixlore.dev>
In-Reply-To: <108330@nixpkgs.nixlore.dev>
References: <108330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108330#issuecomment-753650573
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 09:04 03.01.21, Frederik Rietdijk wrote:
> @FRidh commented on this pull request.
> 
> 
> 
> > @@ -7562,7 +7562,9 @@ in
>  
>    solaar = callPackage ../applications/misc/solaar {};
>  
> -  solanum = callPackage ../servers/irc/solanum {};
> +  solanum = callPackage ../servers/irc/solanum {
> +    autoreconfHook = autoreconfHook269;
> 
> buildPackages.autoreconfHook269 for cross

In this case it probably makes more sense to just explicitly "import" it
in the derivation as that will handle the buildPackages stuff
automatically?
