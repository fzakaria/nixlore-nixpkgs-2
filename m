From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmusicbot: init at 0.3.3, nixos/jmusicbot: init
Date: Fri, 02 Apr 2021 23:33:36 +0000
Message-ID: <117847.rc606500230@nixpkgs.nixlore.dev>
In-Reply-To: <117847.patch.d8a43688c9de@nixpkgs.nixlore.dev>
References: <117847@nixpkgs.nixlore.dev> <117847.patch.d8a43688c9de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117847#discussion_r606500230
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jmusicbot.nix b/nixos/modules/services/audio/jmusicbot.nix
> @@ -0,0 +1,39 @@
> [...]
> +      description = "Discord music bot that's easy to set up and run yourself!";
> +      serviceConfig = {
> +        ExecStart = "${pkgs.jmusicbot}/bin/JMusicBot";
> +        WorkingDirectory = cfg.stateDir;
> +        Restart = "always";
> +        RestartSec = 20;
> +        DynamicUser = true;
> +        StateDirectory = [ name "${cfg.stateDir}" ];

Sorry I didn't explain this well enough. `StateDirectory` won't accept absolute paths. You pass `StateDirectory` a directory name and this will be created in `/var/lib`.

I generally suggest conditionally provisioning the state directory only if the default value is set (like we do for users).

```
serviceConfig = mkMerge [
  {
    ExecStart = ...
  }
  (mkIf (cfg.stateDir == "/var/lib/jmusicbot") { StateDirectory = "jmusicbot"; })
];
```

Then you can set the `description` to this:
```
The directory where config.txt and serversettings.json is saved. If left as the default value this directory will automatically be created before the JMusicBot server starts, otherwise the sysadmin is responsible for ensuring the directory exists with appropriate ownership and permissions. 
```

Let me know if you want further clarification.
