From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 16:52:01 +0000
Message-ID: <180724.rc976774884@nixpkgs.nixlore.dev>
In-Reply-To: <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r976774884
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
> @@ -4,23 +4,29 @@
> [...]
> +  buildInputs = [
>      dns-client
>      happy-eyeballs
> +    cmdliner
>      logs
>      lwt
> +    mtime
>    ];

```suggestion
  buildInputs = [
    cmdliner
    mtime
  ];
  
  propagatedBuildInputs = [
    dns-client
    happy-eyeballs
  ];
```

Source of suggestion:
* ![image](https://user-images.githubusercontent.com/5861043/191563564-765b6b2f-64f3-4319-90f1-0e0dc1c9c97d.png)
* `dns-client` already propagates logs, lwt


Note: Remember to clean-up derivation arguments.
