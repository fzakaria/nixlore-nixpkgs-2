From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: auto-login as the `builder` user
Date: Tue, 03 Jan 2023 15:25:43 +0000
Message-ID: <208772.rc1060691585@nixpkgs.nixlore.dev>
In-Reply-To: <208772.patch.937bc3407d64@nixpkgs.nixlore.dev>
References: <208772@nixpkgs.nixlore.dev> <208772.patch.937bc3407d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208772#discussion_r1060691585
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -59,10 +59,14 @@ in
>      trusted-users = [ "root" user ];
>    };
>  
> -  services.openssh = {
> -    enable = true;
> +  services = {
> +    getty.autologinUser = "builder";

```suggestion
    getty.autologinUser = user;
```
