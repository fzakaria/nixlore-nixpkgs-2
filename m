From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 03:10:20 +0000
Message-ID: <204713.rc1046616884@nixpkgs.nixlore.dev>
In-Reply-To: <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.patch.b0f1bebc7c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1046616884
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
> @@ -0,0 +1,62 @@
> [...]
> +        mdcheck operation that was paused after `duration` time passed.  The
> +        default is to start at 1:05am every day.  If there is no in-progress
> +        operation then nothing will be started.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

```suggestion
  config = mkIf cfg.enable {
    systemd.packages = [ pkgs.mdadm ];
```

Aren't you missing that?
