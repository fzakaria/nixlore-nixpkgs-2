From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 22:20:14 +0000
Message-ID: <232699.rc1198358248@nixpkgs.nixlore.dev>
In-Reply-To: <232699.rc1198246907@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.rc1198246907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198358248
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    {
> +      description = "Reindeer is a tool which takes Rust Cargo dependencies and generates Buck build rules";
> +      homepage = "https://github.com/facebookincubator/reindeer";
> +      license = with licenses; [ mit ];
> +      maintainers = with maintainers; [ nickgerace ];
> +    };
> +
> +  passthru.updateScript = nix-update-script { };

ah I just realized, nix-update only supports it when the repository contains a `Cargo.lock` file. Sorry for the confusion, I think you would have to have a separate update script for now. Or just not have one and manually update it, that would work too. Though I do hope the upstream repo include a Cargo.lock, maybe that could be brought to upstream's attention
