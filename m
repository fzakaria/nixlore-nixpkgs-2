From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 29 Oct 2024 22:56:20 +0000
Message-ID: <230623.c2445473607@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2445473607
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting my progress writing the NixOS module for Wazuh Agent. Having tons of issues getting the agent to run in the context of `/var/ossec` and not the Nix store. Previously, we used rsync to copy all but the persistent files (such as logs and client keys) to `/var/ossec` on every service pre-start. I wanted to explore running it without copying it to `/var/ossec` on every service pre-start. Currently I have it setting up the `/var/ossec` structure, giving it ownership and permissions, and symlinking the binaries:
```nix
      preStart = ''
        # Create required directories and set ownership
        mkdir -p ${stateDir}/{etc/shared,queue,var,wodles,logs,lib,tmp,agentless,active-response}
        find ${stateDir} -type d -exec chmod 750 {} \;
        chown -R ${wazuhUser}:${wazuhGroup} ${stateDir}

        # Generate and copy ossec.config
        cp ${pkgs.writeText "ossec.conf" generatedConfig} ${stateDir}/etc/ossec.conf

        ln -sf ${pkg}/bin/ ${stateDir}
      '';
```
https://github.com/V3ntus/wazuh.nix/blob/6ac0c0d61991301f76239a0538d20c3f4c9bb2c2/modules/wazuh-agent/default.nix#L79-L89

Except the service is failing to start with this error:
```
2024/10/29 16:50:25 wazuh-modulesd[1001562] debug_op.c:116 at _log_function(): DEBUG: Logging module auto-initialized
2024/10/29 16:50:25 wazuh-modulesd[1001562] main.c:77 at main(): DEBUG: Wazuh home directory: /nix/store/dymq1w7hil597v5h32q8jnwdp6v7pviq-wazuh-agent-4.9.1
2024/10/29 16:50:25 wazuh-modulesd[1001562] main.c:173 at wm_setup(): CRITICAL: Couldn't create PID file: (Read-only file system)
2024/10/29 16:50:25 wazuh-modulesd[1001562] main.c:189 at wm_cleanup(): ERROR: Couldn't delete PID file.
```

The output is from [line 240 of wazuh-control](https://github.com/wazuh/wazuh/blob/d05909a110b4376fae657ca4b8ceb3bc6b17fe66/src/init/wazuh-server.sh#L240) which calls each daemon to test the configuration. ~~I have no idea where the source code for wazuh-modulesd is and I'm starting to think that parts of Wazuh are closed-source.~~ (Found it https://github.com/wazuh/wazuh/blob/v4.9.1/src/wazuh_modules/main.c) It's possible wazuh-modulesd is resolving the symlink and looking at the nix store path (https://github.com/wazuh/wazuh/blob/030da3527b7031348ae3f686aae663621d981c26/src/wazuh_modules/main.c#L172). I wasn't able to find any occurences of `/nix/store` in `/var/ossec` config files.

Here's my progress so far: https://github.com/V3ntus/wazuh.nix
