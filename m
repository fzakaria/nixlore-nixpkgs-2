From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: patchShebangs instead of specifying interpreter at use site
Date: Mon, 24 Oct 2022 06:08:50 +0000
Message-ID: <196140.rc1002908531@nixpkgs.nixlore.dev>
In-Reply-To: <196140.rc1002907603@nixpkgs.nixlore.dev>
References: <196140@nixpkgs.nixlore.dev> <196140.rc1002907603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196140#discussion_r1002908531
X-GitHub-Login: etu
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

Once I've read the error message again I agree with it... It's not an absolute path, it's a relative path. It's also not an executable name. So maybe we should just make `ExecStart = "${cfg.package}/app/actualize_script.php";` and it should be fine.

EDIT: I tried this in: https://github.com/etu/nixconfig/commit/d0129de671d145906144bbda2ebe2ef160ce847f it works for me, so it should do the job for everyone else as well when applied to nixpkgs :slightly_smiling_face:
