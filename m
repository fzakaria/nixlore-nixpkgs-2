From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 18 Oct 2023 20:52:51 +0000
Message-ID: <257733.rc1364522641@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1364521458@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1364521458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1364522641
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +        Type = "simple";
> +        Restart = "on-failure";
> +        EnvironmentFile = "";
> +        ExecStartPre = [
> +          "${pkgs.envsubst}/bin/envsubst -i ${configFile} -o ${tmpConfigFile}"
> +          "${pkgs.coreutils}/bin/cp ${tmpConfigFile} ${cfg.dataDir}/.local/share/Tachidesk/server.conf"
> +          "${pkgs.coreutils}/bin/rm ${tmpConfigFile}"

I tried but it seemed that envsubst wouldn't work directly by putting `dataDir` directly. I double-check this
