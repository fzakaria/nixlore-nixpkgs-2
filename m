From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix build for dotnet-sdk versions below 6
Date: Thu, 11 Aug 2022 09:48:17 +0000
Message-ID: <185021.c1211766240@nixpkgs.nixlore.dev>
In-Reply-To: <185021@nixpkgs.nixlore.dev>
References: <185021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185021#issuecomment-1211766240
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @mdarocha,
> 
> Thanks for your patch, it addresses an issue I have discovered with #185327. Two questions from my side:
> 
> 1. Are you sure this syntax is not deprecated, and will not become invalid in the future. If that's the case, we should match against the tools version and use the proper one.
> 2. The same flags are set in dotnet-install-hook.sh, but you changed them at only one place. Is that on purpose ? Did you try you PR on affected packages ?
> 
> To test a change like this, you can use nix-review (nixpkgs-review) to get a summary of which packages fail to build.

Yes, I tested it. This syntax is the generic syntax used to set MSBuild properties, so I dont think it will deprecate soon. The `--self-contained` and `--no-selfcontained` flags are simply an easier way to set the `SelfContained` property, and can be considered equivalent to setting `-p:SelfContained`.

I didn't change the flags in install since `--self-contained` in `dotnet publish` is supported by all our sdk versions.

I think adding code to check sdk version would be more complex that this solution.
