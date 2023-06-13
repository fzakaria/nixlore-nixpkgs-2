From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Tue, 13 Jun 2023 23:32:45 +0000
Message-ID: <236389.rc1228805193@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1221394970@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1221394970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1228805193
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -67,9 +67,9 @@ in
>         '';
>      };
>      hostPort = mkOption {
> -      default = 22;
> +      default = 31022;

I've updated this PR and added a way for consumers to be able to override `darwin.builder` more easily:

[darwin.builder: allow overriding configuration](https://github.com/NixOS/nixpkgs/commit/dac055259ad4b2972abbffd805b672e40d912c2a)

My preference would be changing the default so that future users don't have to deal with exposing the VM on port 22, and with the above change, existing users can choose to use the existing port or switch to a different port with the updated instructions in the documentation.
