From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Wed, 22 Mar 2023 04:46:03 +0000
Message-ID: <222155.rc1144223991@nixpkgs.nixlore.dev>
In-Reply-To: <222155.rc1144102431@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.rc1144102431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144223991
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix
> @@ -0,0 +1,51 @@
> [...]
> +      lib.composeManyExtensions overlays;
> +  };
> +
> +  nixpkgsSubmodule = with types; submodule {
> +    options = {
> +      overlays = mkOption {
> +        type = listOf nixpkgsOverlaySubmodule;
> +        description = "Nixpkgs overlays";

> Hi, and thank you for proposing a contribution!
> 
> This is quite a significant addition, so I've made thorough first review as you can see.
> 
> I think your commit messages are really interesting. Do you have tooling to process those sexprs? We do have some guidelines for the format of commit messages. Would you be willing to adapt to those? They're listed [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes). They're probably not hugely specific rules for these commits, but I know that the other contributors will appreciate commit messages that fit in with the rest; certainly for the title part of the message.
> 
> I'd also like to ask you to squash your commits in the end, but keep a commit boundary between changes that could be used separately, such as for example the addition of `types.overlay`.

Yes, those are a proof of concept lang being developped dynamically. They will be processed eventually, when the first sajban implementation is out. For sure, I will learn about NixOS style commits and squash this PR when done. This is just a documenting PR. Thank you so much for flake-parts and for your review. I will be sending you some ouf our tokens when they come out in a few weeks. I'd be happy to have you on a live podcast to discuss Nix and its future. Cheers.
