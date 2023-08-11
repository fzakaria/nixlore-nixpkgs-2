From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Fri, 11 Aug 2023 16:12:12 +0000
Message-ID: <248390.rc1291550476@nixpkgs.nixlore.dev>
In-Reply-To: <248390.rc1290808459@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.rc1290808459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1291550476
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -301,13 +310,13 @@ in {
>        };
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}";
> +        ExecStart = "${cfg.package}/bin/picom --config ${configFile}";

Oh, I did not notice that.  However, it works, but will emit a warning about not setting `matemainProgram`.
