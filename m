From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Tue, 07 Mar 2023 08:15:28 +0000
Message-ID: <217482.rc1127500690@nixpkgs.nixlore.dev>
In-Reply-To: <217482.rc1126482535@nixpkgs.nixlore.dev>
References: <217482@nixpkgs.nixlore.dev> <217482.rc1126482535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482#discussion_r1127500690
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -441,9 +448,6 @@ in {
>            export HEADSCALE_DB_PASS="$(head -n1 ${escapeShellArg cfg.settings.db_password_file})"
>          ''}
>  
> -        ${optionalString (cfg.settings.oidc.client_secret_file != null) ''

OK, I tried to take a stab at this. Since all options are strictly specified, I think it makes sense to keep `client_secret_path` where it is, and rename `client_secret_file` to that setting. If I do such rename:

```
    (mkRenamedOptionModule ["services" "headscale" "settings" "oidc" "client_secret_file"] ["services" "headscale" "settings" "oidc" "client_secret_path"])
```

NixOS will complain:
```
error: evaluation aborted with the following error message: 'cannot find attribute `services.headscale.settings.oidc.client_secret_file''
```

That's probably because `settings` is already defined. If I remove the `settings`, it works as intended. Thus I am not sure if there is a way to change `client_secret_file` to `client_secret_path`. I grepped around in nixpks and did not find anything close.

Suggestions?
