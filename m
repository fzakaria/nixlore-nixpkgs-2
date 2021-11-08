From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 13:28:18 +0000
Message-ID: <145035.rc744722845@nixpkgs.nixlore.dev>
In-Reply-To: <145035.patch.5609f84d1b77@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.patch.5609f84d1b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744722845
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
> @@ -0,0 +1,91 @@
> [...]
> +              port = 8080;
> +              scope = "/var/lib/webdav";
> +              modify = true;
> +              auth = true;
> +              users = [
> +                {
> +                  username = "username";
> +                  password = "password";

```suggestion
                  username: "{env}ENV_USERNAME"
                  password: "{env}ENV_PASSWORD"
```

Please don't promote storing credentials in the nix store. This software offers the ability to keep credentials outside of configuration and we should promote using the software in this way!
