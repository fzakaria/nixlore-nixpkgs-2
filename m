From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: manual improvements & pass secrets via the environment to `nextcloud-occ`
Date: Thu, 07 Oct 2021 22:33:07 +0000
Message-ID: <140775.rc724578698@nixpkgs.nixlore.dev>
In-Reply-To: <140775.patch.f57bed88326b@nixpkgs.nixlore.dev>
References: <140775@nixpkgs.nixlore.dev> <140775.patch.f57bed88326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140775#discussion_r724578698
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -321,8 +321,8 @@ in {
>              This mounts a bucket on an Amazon S3 object storage or compatible
>              implementation into the virtual filesystem.
> 
> -            See nextcloud's documentation on "Object Storage as Primary
> -            Storage" for more details.
> +            Further details about this feature can be found in the
> +            <link xlink:href="https://docs.nextcloud.com/server/22/admin_manual/configuration_files/primary_storage.html">upstream documentation</link>.

To prevent having to hardcode `22` here, this might work:
```suggestion
            <link xlink:href="https://docs.nextcloud.com/server/${lib.versions.major cfg.package.version}/admin_manual/configuration_files/primary_storage.html">upstream documentation</link>.
```
ATTENTION: untested - please make sure it properly evaluates first!
