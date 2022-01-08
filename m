From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody-filer: init at unstable-2021-05-24
Date: Sat, 08 Jan 2022 15:13:54 +0000
Message-ID: <153986.rc780677305@nixpkgs.nixlore.dev>
In-Reply-To: <153986.rc780676407@nixpkgs.nixlore.dev>
References: <153986@nixpkgs.nixlore.dev> <153986.rc780676407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153986#discussion_r780677305
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
> @@ -0,0 +1,64 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.prosody-filer.settings = {
> +      listenport = mkDefault "127.0.0.1:5050";
> +      uploadSubDir = mkDefault "upload/";

`uploadSubDir` is not a filesystem path, it's a sub-URL (`/upload` is the standard). There is also a required `storeDir` parameter, which can be situated in various places depending on your needs. Personally I have it pointing to `/srv/http/nginx/upload`, which I hook up to nginx (and create using `tmpfiles.d`).
