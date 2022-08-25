From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Thu, 25 Aug 2022 19:57:56 +0000
Message-ID: <137003.rc955367501@nixpkgs.nixlore.dev>
In-Reply-To: <137003.rc952706852@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.rc952706852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r955367501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -265,14 +278,21 @@ in
> [...]
> +        secrets =
> +          [ "jicofo-component-secret"
> +            "jicofo-user-secret"
> +            "jibri-auth-secret"
> +            "jibri-recorder-secret"
> +            "jigasi-user-secret"
> +            "jigasi-component-secret"
> +          ] ++ (optional (cfg.videobridge.passwordFile == null) "videobridge-secret");

```suggestion
        secrets =
          [ "jicofo-component-secret"
            "jicofo-user-secret"
            "jibri-auth-secret"
            "jibri-recorder-secret"
            "jigasi-user-secret"
            "jigasi-component-secret"
           ] ++ optional (cfg.videobridge.passwordFile == null) "videobridge-secret"; 
```
