From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 21 Sep 2023 11:17:24 +0000
Message-ID: <256407.rc1332895699@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1332870783@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1332870783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1332895699
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -50,9 +103,10 @@ in {
>        path = with pkgs; [ bash ];
>        documentation = [ "https://github.com/rust-motd/rust-motd/blob/v${pkgs.rust-motd.version}/README.md" ];
>        description = "motd generator";
> +      wantedBy = [ "multi-user.target" ];

I think it's fine having it in this PR. As you say, it lives in its own commit anyways.
