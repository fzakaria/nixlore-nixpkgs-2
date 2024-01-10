From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Wed, 10 Jan 2024 23:52:49 +0000
Message-ID: <231684.rc1448116775@nixpkgs.nixlore.dev>
In-Reply-To: <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.patch.eebf10f83d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1448116775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,406 @@
> [...]
> +      type = listOf str;
> +      default = [
> +        "--name=pretalx"
> +      ];
> +      example = [
> +        # https://docs.pretalx.org/administrator/installation.html#step-6-starting-pretalx-as-a-service
> +        "--name=pretalx"
> +        "--worker=4"

```suggestion
        "--workers=4"
```
```
Jan 11 00:51:28 pretalx gunicorn[917]: gunicorn: error: ambiguous option: --worker=4 could match --workers, --worker-class, --worker-connections, --worker-tmp-dir
```
