From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 15 Dec 2022 03:24:48 +0000
Message-ID: <206179.rc1049177658@nixpkgs.nixlore.dev>
In-Reply-To: <206179@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1049177658
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -92,6 +92,10 @@ rec {
>      # Alternative to listsAsDuplicateKeys, converts list to non-list
>      # listToValue :: [IniAtom] -> IniAtom
>      listToValue ? null,
> +    # Allows atoms directly at the root
> +    globalSection ? false,
> +    # Appended to generated text
> +    extraConfig ? null, # null or string

I think having this as an argument to the generator isn't the best, but just a quick hack so I can get feedback.

My preferred solution would just be to remove `services.gitea.extraConfig` and not have to deal with this at all. For Gitea since the config format is plain ini, `extraConfig` has very little value since Nix can already represent everything that `extraConfig` can.

I do see the value in not breaking existing configs though, so if we want to keep the `extraConfig` option, I think this would be better implemented by adding a function to the format. Something like `generateText` which would do what `generate` does but without creating a file, just returning a string.  

Basically:
```nix
{
  generateText = value: ...;
  generate = name: value: pkgs.writeText name (generateText value);
}
```

Seeing as formats where defined with an RFC, I wanted to get feedback before doing that.
Adding `generateText` is far from as major as introducing formats, so I didn't think I'd create an RFC just yet. And this is my first real Nix(OS) contribution so that'd be a bit much :smile:
