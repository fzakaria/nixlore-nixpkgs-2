From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 21 Sep 2023 11:12:10 +0000
Message-ID: <256407.rc1332890096@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1332870783@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1332870783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1332890096
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -50,9 +103,10 @@ in {
>        path = with pkgs; [ bash ];
>        documentation = [ "https://github.com/rust-motd/rust-motd/blob/v${pkgs.rust-motd.version}/README.md" ];
>        description = "motd generator";
> +      wantedBy = [ "multi-user.target" ];

Yes, correct. This was more of a "why didn't I do it already that way"-moment and that's also the reason why this is in its own commit. If everybody agrees on that, I'd say we'll merge it right in, otherwise I'm happy to remove it from this branch and open up another PR for it.
