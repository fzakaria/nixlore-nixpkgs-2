From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody-filer: init at unstable-2021-05-24
Date: Sat, 08 Jan 2022 13:37:27 +0000
Message-ID: <153986.rc780669722@nixpkgs.nixlore.dev>
In-Reply-To: <153986.rc780666275@nixpkgs.nixlore.dev>
References: <153986@nixpkgs.nixlore.dev> <153986.rc780666275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153986#discussion_r780669722
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
> @@ -0,0 +1,63 @@
> [...]
> +      listenport = mkDefault "127.0.0.1:5050";
> +      uploadSubDir = mkDefault "upload/";
> +    };
> +
> +    users.users.prosody-filer = {
> +      group = "prosody-filer";
> +      isSystemUser = true;
> +      uid = config.ids.uids.prosody-filer;

Yeah, `DynamicUser` won't work here -- however you are correct, we can dynamically allocate user here.
