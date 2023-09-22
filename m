From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Fri, 22 Sep 2023 14:11:24 +0000
Message-ID: <255802.rc1334437952@nixpkgs.nixlore.dev>
In-Reply-To: <255802.rc1334366410@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev> <255802.rc1334366410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#discussion_r1334437952
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -2,9 +2,12 @@
>  , substituteAll
>  , lib
>  , vencord-web-extension
> +, electron_24

I don't really understand

doing  `electron ? electron_24,` results in variable `electron_24` not found.
and either way it wouldn't care about the `? electron_24` part because callPackage will assign electron to electron_26 (cuz the packacge already exists)

I think we should keep it as `electron_25 = electron_24` for now. The only problem with it that I can think of is that when webcord changes electron versions, that line will no longer do anything. But no idea how to solve it and this probably shouldn't be dealt with in this PR..
