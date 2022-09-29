From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Thu, 29 Sep 2022 11:43:28 +0000
Message-ID: <186894.rc983436616@nixpkgs.nixlore.dev>
In-Reply-To: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r983436616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ldflags = [
> +    "-w -s"
> +    "-X main.buildVersion=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd doggo --fish --name doggo.fish completions/doggo.fish
> +    installShellCompletion --cmd doggo --zsh --name _doggo completions/doggo.zsh

```suggestion
    installShellCompletion --cmd doggo \
      --fish --name doggo.fish completions/doggo.fish \
      --zsh --name _doggo completions/doggo.zsh
```
