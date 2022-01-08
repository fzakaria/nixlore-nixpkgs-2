From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody-filer: init at unstable-2021-05-24
Date: Sat, 08 Jan 2022 15:16:46 +0000
Message-ID: <153986.rc780677555@nixpkgs.nixlore.dev>
In-Reply-To: <153986.rc780676154@nixpkgs.nixlore.dev>
References: <153986@nixpkgs.nixlore.dev> <153986.rc780676154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153986#discussion_r780677555
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/prosody-filer.nix b/nixos/modules/services/web-apps/prosody-filer.nix
> @@ -0,0 +1,64 @@
> [...]
> +    users.groups.prosody-filer = { };
> +
> +    systemd.services.prosody-filer = {
> +      description = "Prosody file upload server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {

Sure! I see a lot of supported flags for sandboxing. Are there any good places to take example from for simple network services?
