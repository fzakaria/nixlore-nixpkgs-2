From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: patchShebangs instead of specifying interpreter at use site
Date: Mon, 24 Oct 2022 09:36:10 +0000
Message-ID: <196140.rc1003100154@nixpkgs.nixlore.dev>
In-Reply-To: <196140.rc1002907603@nixpkgs.nixlore.dev>
References: <196140@nixpkgs.nixlore.dev> <196140.rc1002907603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196140#discussion_r1003100154
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -267,7 +267,7 @@ in
>            Group = "freshrss";
>            StateDirectory = "freshrss";
>            WorkingDirectory = cfg.package;
> -          ExecStart = "${pkgs.php}/bin/php ./app/actualize_script.php";
> +          ExecStart = "./app/actualize_script.php";

i’m not sure why this doesn’t error on my machine… but you’re totally right: nowhere else in nixpkgs do we use a `./` relative path for ExecStart. i’ll throw up that one-liner patch as a PR in a bit here when i’m free, if nobody’s already done it.
