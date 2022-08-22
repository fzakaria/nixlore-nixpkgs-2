From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Mon, 22 Aug 2022 14:06:09 +0000
Message-ID: <187118.rc951484618@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc949700178@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc949700178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r951484618
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;

> Maybe instead of adding a separate comment, we should get the SDK with the largest version from the arguments? I don't see a reason for not leaving the highest SDK as the CLI, so I think this might warrant some further discussion

You might want to build a legacy project with an older CLIs `dotnet build`, while still having a newer version available to be used internally. AFAIK backwards incompatibilities are a thing with these. I think always using the latest version is even less clear, and also allows for less flexibility.

> I see, thing is, the runtimes also do have a CLI, although if you aren't combining SDKs I don't really see much use for this other than combining different runtimes for running different programs (although for that, buildDotnetModule would be more indicated).

I do agree that something like `buildDotnetModule` would be the better option here, but in my opinion we should provide more imperative solutions for the problem with `combinePackages` as well. We might as well give the end user the option to intuatively use it.
