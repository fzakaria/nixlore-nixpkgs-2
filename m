From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sat, 04 Jun 2022 17:59:15 +0000
Message-ID: <175919.rc889599924@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r889599924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/healthchecks
> +    cp -r . $out/opt/healthchecks
> +    chmod +x $out/opt/healthchecks/manage.py
> +    cp ${localSettings} $out/opt/healthchecks/hc/local_settings.py
> +    makeWrapper $out/opt/healthchecks/manage.py $out/bin/healthchecks \

```suggestion
    makeWrapper $out/opt/healthchecks/manage.py $out/bin/healthchecks-manage \
```
nextcloud does something similar. or healthchecks-manage.py
