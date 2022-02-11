From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jmusicbot: add option services.jmusicbot.package
Date: Fri, 11 Feb 2022 01:16:15 +0000
Message-ID: <159073.rc804280210@nixpkgs.nixlore.dev>
In-Reply-To: <159073.patch.aa3b5669c290@nixpkgs.nixlore.dev>
References: <159073@nixpkgs.nixlore.dev> <159073.patch.aa3b5669c290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159073#discussion_r804280210
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jmusicbot.nix b/nixos/modules/services/audio/jmusicbot.nix
> @@ -27,7 +34,7 @@ in
>        after = [ "network-online.target" ];
>        description = "Discord music bot that's easy to set up and run yourself!";
>        serviceConfig = mkMerge [{
> -        ExecStart = "${pkgs.jmusicbot}/bin/JMusicBot";
> +        ExecStart = "${package}/bin/JMusicBot";

```suggestion
        ExecStart = "${cfg.package}/bin/JMusicBot";
```

This change shouldn't work without this, right?
