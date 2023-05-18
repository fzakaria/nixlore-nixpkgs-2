From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-videobridge: refactor broken `apis` option to `colibriRestApi`
Date: Thu, 18 May 2023 16:11:03 +0000
Message-ID: <232534.rc1198011574@nixpkgs.nixlore.dev>
In-Reply-To: <232534.patch.cb81bd9340b4@nixpkgs.nixlore.dev>
References: <232534@nixpkgs.nixlore.dev> <232534.patch.cb81bd9340b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232534#discussion_r1198011574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-videobridge.nix b/nixos/modules/services/networking/jitsi-videobridge.nix
> @@ -43,13 +43,17 @@ let
> [...]
>    };
>  
>    # Allow overriding leaves of the default config despite types.attrs not doing any merging.
>    jvbConfig = recursiveUpdate defaultJvbConfig cfg.config;
>  in
>  {
> +  imports = [
> +        (mkRemovedOptionModule [ "services" "jitsi-videobridge" "apis" ] "services.jitsi-videobridge.apis was broken and has been migrated into the boolean option services.jitsi-videobridge.colibriRestApi. It is set to false by default, setting it to true will correctly enable the private /colibri rest API.")

```suggestion
    (mkRemovedOptionModule [ "services" "jitsi-videobridge" "apis" ]
      "services.jitsi-videobridge.apis was broken and has been migrated into the boolean option services.jitsi-videobridge.colibriRestApi. It is set to false by default, setting it to true will correctly enable the private /colibri rest API."
    )
```
