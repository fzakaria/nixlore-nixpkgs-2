From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: allow access to audio devices when jukebox-enabled
Date: Sun, 16 Jul 2023 15:33:43 +0000
Message-ID: <243799.rc1264703034@nixpkgs.nixlore.dev>
In-Reply-To: <243799.patch.078a79e8546c@nixpkgs.nixlore.dev>
References: <243799@nixpkgs.nixlore.dev> <243799.patch.078a79e8546c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243799#discussion_r1264703034
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -41,7 +41,11 @@ in
>        description = "Gonic Media Server";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      serviceConfig = {
> +      serviceConfig = let

Honestly, I think it's fair to not make this conditional. It wouldn't hurt too much to have it "less-hardened" always.
