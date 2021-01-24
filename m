From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't `createHome` for the `hydra` user
Date: Sun, 24 Jan 2021 23:56:53 +0000
Message-ID: <110722.rc563405506@nixpkgs.nixlore.dev>
In-Reply-To: <110722.rc563402023@nixpkgs.nixlore.dev>
References: <110722@nixpkgs.nixlore.dev> <110722.rc563402023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110722#discussion_r563405506
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -231,7 +231,6 @@ in
>      users.users.hydra =
>        { description = "Hydra";
>          group = "hydra";
> -        createHome = true;
>          home = baseDir;

Better yet, we should add to the NixOS manual to never use `createHome` to provision directories. It is almost **always** a bad idea.
