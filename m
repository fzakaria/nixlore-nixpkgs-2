From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: Create superuser idempotently
Date: Wed, 16 Nov 2022 01:19:42 +0000
Message-ID: <188843.rc1023409488@nixpkgs.nixlore.dev>
In-Reply-To: <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev> <188843.patch.f6e4d996f0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843#discussion_r1023409488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
> @@ -57,13 +57,40 @@ py.pkgs.buildPythonApplication rec {
> [...]
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/opt/healthchecks
>      cp -r . $out/opt/healthchecks
>      chmod +x $out/opt/healthchecks/manage.py
>      cp ${localSettings} $out/opt/healthchecks/hc/local_settings.py
> +    cp ${createSuperuser} $out/opt/healthchecks/hc/create_superuser.py

```suggestion
    ln -s ${localSettings} $out/opt/healthchecks/hc/local_settings.py
    ln -s ${createSuperuser} $out/opt/healthchecks/hc/create_superuser.py
```
