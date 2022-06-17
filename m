From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Fri, 17 Jun 2022 12:28:20 +0000
Message-ID: <162548.c1158822674@nixpkgs.nixlore.dev>
In-Reply-To: <162548@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#issuecomment-1158822674
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies for taking so long to get to this.
> 
> This looks great! Other than my minor grammar suggestions, I just have one thing we should discuss: `nuget-to-nix`.
> 
> Specifically, I think we should replace the current version with a version adapted from [this update script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/roslyn/create-deps.sh), which would allow for custom NuGet repositories like [nuget2nix](https://github.com/winterqt/nuget2nix) does.
> 
> Thoughts?

The omnisharp script has a couple problems , for example making a lot of network requests to verify which package source should be used, which makes it pretty slow.

I made some changes to nuget-to-nix in https://github.com/NixOS/nixpkgs/pull/178004 which allow it to support alternative package sources, and it minimizes the number of network requests compared to the omnisharp. Maybe you can consider adapting it instead?
