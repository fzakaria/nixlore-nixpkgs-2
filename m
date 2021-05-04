From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Tue, 04 May 2021 15:27:38 +0000
Message-ID: <121706.rc625881146@nixpkgs.nixlore.dev>
In-Reply-To: <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev> <121706.patch.5f42984b67ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#discussion_r625881146
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kratos/default.nix b/pkgs/applications/misc/kratos/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "ory";
> +    repo = "kratos";
> +    rev = "fa7fa701051c819ac74c919bc52721c57f662fb8";
> +    sha256 = "1jyhb5cs532msqfgnhn6bnnqw6d94g3pjgirklbrysd3z4f32f8g";
> +  };
> +
> +  vendorSha256 = "1n5g6mrr5c8z6y3ncpkap971n6m5qimpfqkq8vjgl8jkih4m282x";
> +  buildPhase = ''

You should

runHook preBuild

here, and 

runHook postBuild

at the end or you'll get confusing build failures.
