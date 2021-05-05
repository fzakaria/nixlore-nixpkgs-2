From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] Disnix update
Date: Wed, 05 May 2021 21:05:27 +0000
Message-ID: <121831.rc626896711@nixpkgs.nixlore.dev>
In-Reply-To: <121831.patch.aa6c2435540f@nixpkgs.nixlore.dev>
References: <121831@nixpkgs.nixlore.dev> <121831.patch.aa6c2435540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121831#discussion_r626896711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dysnomia/default.nix b/pkgs/tools/package-management/disnix/dysnomia/default.nix
> @@ -25,16 +28,17 @@ assert enableMongoDatabase -> (mongodb != null && mongodb-tools != null);
>  assert enableInfluxDatabase -> influxdb != null;
>  assert enableSupervisordProgram -> supervisor != null;
>  assert enableDockerContainer -> docker != null;
> +assert enableNginxWebApplication -> nginx != null;
> +assert enableS6RCService -> s6-rc != null;
> +assert enableXinetdService -> xinetd != null;

If you remove ``? null`` from all packages we do not need this now duplicated check.
