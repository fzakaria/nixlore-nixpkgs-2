From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Wed, 24 Aug 2022 00:17:01 +0000
Message-ID: <186894.rc953206127@nixpkgs.nixlore.dev>
In-Reply-To: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r953206127
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      ];
> +
> +      postInstall = ''
> +        installShellCompletion --cmd doggo --fish --name doggo.fish completions/doggo.fish
> +        installShellCompletion --cmd doggo --zsh --name _doggo completions/doggo.zsh
> +      '';
> +
> +      meta = {

```suggestion
      meta = with lib; {
```

and remove the top-level `with lib;` on line 11, it's not needed there.
