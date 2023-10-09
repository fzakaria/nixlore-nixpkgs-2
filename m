From: "aschleck" <aschleck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia: fabricmanager shouldn't conflict with persistenced
Date: Mon, 09 Oct 2023 01:10:15 +0000
Message-ID: <259887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259887
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on these drivers! It's incredible to be able to write some code and have nvidia come up so easily.

### Describe the bug

There is currently an assert that fabricmanager is not enabled if persistenced or settings are enabled: https://github.com/NixOS/nixpkgs/blob/9b95f21cdb383f56c5a769240c946ef376778fb9/pkgs/os-specific/linux/nvidia-x11/generic.nix#L55

I am not clear on why the persistence part of the check was written. I have multiple GPU Ubuntu servers that have both nv-fabricmanager and nvidia-persistenced running and everything seems fine. I believe this check should be relaxed to only ensuring that fabricmanager is not enabled if settings is enabled.

Is there some bad behavior that happens when they are both turned on? I thought about making a PR but assume there is a good reason for this check so thought I would ask here first.

### Steps To Reproduce

I put this in my /etc/nixos/configuration.nix file:
```
  nvidiaDriver = config.boot.kernelPackages.nvidiaPackages.mkDriver {
    version = "535.104.05";
    url = "https://us.download.nvidia.com/tesla/535.104.05/NVIDIA-Linux-x86_64-535.104.05.run";
    fabricmanagerSha256 = "sha256-1xyLtpuQQh2Odhk3te1Lm26B7K5YH3q8/Z4fw1FIh5E=";
    persistencedSha256 = "sha256-uqT++w0gZRNbzyqbvP3GBqgb4g18r6VM3O8AMEfM7GU=";
    sha256_64bit = "sha256-L51gnR2ncL7udXY2Y1xG5+2CU63oh7h8elSC4z/L7ck=";

    useSettings = false;
    usePersistenced = true;
    useFabricmanager = true;
  };
```
(some extra configuration.nix stuff that I think is unimportant but just in case)
```
  boot.kernelModules = [ "nvidia" ];
  hardware.firmware = [ nvidiaDriver.firmware ];
  systemd.tmpfiles.rules = [ "L+ /run/opengl-driver - - - - ${nvidiaDriver}" ];
  hardware.nvidia = {
    datacenter.enable = true; # pull in the fabric-manager etc
    package = nvidiaDriver;
    open = true; # pulls in firmware

    datacenter.settings = {
      # NVIDIA Fabric Manager configuration file.
      # Note: This configuration file is read during Fabric Manager service startup. So, Fabric Manager
      # service restart is required for new settings to take effect.

      #	Description: Fabric Manager logging levels
      #	Possible Values:
      #		0  - All the logging is disabled
      #		1  - Set log level to CRITICAL and above
      #		2  - Set log level to ERROR and above
      #		3  - Set log level to WARNING and above
      #		4  - Set log level to INFO and above
      LOG_LEVEL=4;

      #	Description: Filename for Fabric Manager logs
      #	Possible Values:
      #       Full path/filename string (max length of 256). Logs will be redirected to console(stderr)
      #       if the specified log file can't be opened or the path is empty.
      LOG_FILE_NAME="/var/log/fabricmanager.log";

      #	Description: Append to an existing log file or overwrite the logs
      #	Possible Values:
      #		0  - No  (Log file will be overwritten)
      #		1  - Yes (Append to existing log)
      LOG_APPEND_TO_LOG=1;

      #	Description: Max size of log file (in MB)
      #	Possible Values:
      #		Any Integer values
      LOG_FILE_MAX_SIZE=1024;

      #   Description: Number of times the FM log is rotated once it reaches LOG_FILE_MAX_SIZE
      #   Possible Values:
      #       0                - Log is not rotated. Logging is stopped once the FM log file reaches
      #                          the size specified in LOG_FILE_MAX_SIZE
      #       Non-zero Integer - Log is rotated upto the number of times specified in LOG_MAX_ROTATE_COUNT,
      #                          after the size of the log file reaches the size specified in LOG_FILE_MAX_SIZE.
      #                          Combined FM log size is LOG_FILE_MAX_SIZE multipled by LOG_MAX_ROTATE_COUNT+1
      #                          Once this threshold is reached, the oldest log file is purged and reused.
      LOG_MAX_ROTATE_COUNT=3;

      #	Description: Redirect all the logs to syslog instead of logging to file
      #	Possible Values:
      #		0  - No
      #		1  - Yes
      LOG_USE_SYSLOG=0;

      #	Description: daemonize Fabric Manager on start-up
      #	Possible Values:
      #       0  - No (Do not daemonize and run fabric manager as a normal process)
      #       1  - Yes (Run Fabric Manager process as Unix daemon
      DAEMONIZE=1;

      #	Description: Network interface to listen for Global and Local Fabric Manager communication
      #	Possible Values:
      #		A valid IPv4 address. By default, uses loopback (127.0.0.1) interface
      BIND_INTERFACE_IP="127.0.0.1";

      #	Description: Starting TCP port number for Global and Local Fabric Manager communication
      #	Possible Values:
      #		Any value between 0 and 65535
      STARTING_TCP_PORT=16000;

      #   Description: Use Unix sockets instead of TCP Socket for Global and Local Fabric Manager communication
      #	Possible Values:
      #		Unix domain socket path (max length of 256)
      #	Default Value:
      #		Empty String (TCP socket will be used instead of Unix sockets)
      UNIX_SOCKET_PATH="";

      #	Description: Fabric Manager Operating Mode
      #	Possible Values:
      #       0  - Start Fabric Manager in Bare metal or Full pass through virtualization mode
      #       1  - Start Fabric Manager in Shared NVSwitch multitenancy mode.
      #       2  - Start Fabric Manager in vGPU based multitenancy mode.
      FABRIC_MODE=0;

      #	Description: Restart Fabric Manager after exit. Applicable only in Shared NVSwitch or vGPU based multitenancy mode
      #	Possible Values:
      #       0  - Start Fabric Manager and follow full initialization sequence
      #       1  - Start Fabric Manager and follow Shared NVSwitch or vGPU based multitenancy mode resiliency/restart sequence.
      FABRIC_MODE_RESTART=0;

      #	Description: Specify the filename to be used to save Fabric Manager states.
      #                    Valid only if Shared NVSwitch or vGPU based multitenancy mode is enabled
      #	Possible Values:
      #	    Full path/filename string (max length of 256)
      STATE_FILE_NAME="/tmp/fabricmanager.state";

      #	Description: Network interface to listen for Fabric Manager SDK/API to communicate with running FM instance.
      #	Possible Values:
      #		A valid IPv4 address. By default, uses loopback (127.0.0.1) interface
      FM_CMD_BIND_INTERFACE="127.0.0.1";

      #	Description: TCP port number for Fabric Manager SDK/API to communicate with running FM instance.
      #	Possible Values:
      #		Any value between 0 and 65535
      FM_CMD_PORT_NUMBER=6666;

      #	Description: Use Unix sockets instead of TCP Socket for Fabric Manager SDK/API communication
      #	Possible Values:
      #		Unix domain socket path (max length of 256)
      #	Default Value:
      #		Empty String (TCP socket will be used instead of Unix sockets)
      FM_CMD_UNIX_SOCKET_PATH="";

      #   Description: Fabric Manager does not exit when facing failures
      #   Possible Values:
      #       0 – Fabric Manager service will terminate on errors such as, NVSwitch and GPU config failure,
      #           typical software errors etc.
      #       1 – Fabric Manager service will stay running on errors such as, NVSwitch and GPU config failure,
      #           typical software errors etc. However, the system will be uninitialized and CUDA application
      #           launch will fail.
      FM_STAY_RESIDENT_ON_FAILURES=0;

      #   Description: Degraded Mode options when there is an Access Link Failure (GPU to NVSwitch NVLink failure)
      #   Possible Values:
      #       In bare metal or full passthrough virtualization mode
      #       0  - Remove the GPU with the Access NVLink failure from NVLink P2P capability
      #       1  - Disable the NVSwitch and its peer NVSwitch, which reduces NVLink P2P bandwidth
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #
      #       In Shared NVSwitch or vGPU based multitenancy mode
      #       0  - Disable partitions which are using the Access Link failed GPU
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #       1  - Disable the NVSwitch and its peer NVSwitch,
      #            all partitions will be available but with reduced NVLink P2P bandwidth
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      ACCESS_LINK_FAILURE_MODE=0;

      #   Description: Degraded Mode options when there is a Trunk Link Failure (NVSwitch to NVSwitch NVLink failure)
      #   Possible Values:
      #       In bare metal or full passthrough virtualization mode
      #       0  - Exit Fabric Manager and leave the system/NVLinks uninitialized
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #       1  - Disable the NVSwitch and its peer NVSwitch, which reduces NVLink P2P bandwidth
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #
      #       In Shared NVSwitch or vGPU based multitenancy mode
      #       0  - Remove partitions that are using the Trunk NVLinks
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #       1  - Disable the NVSwitch and its peer NVSwitch,
      #            all partitions will be available but with reduced NVLink P2P bandwidth
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      TRUNK_LINK_FAILURE_MODE=0;

      #   Description: Degraded Mode options when there is a NVSwitch failure or an NVSwitch is excluded
      #   Possible Values:
      #       In bare metal or full passthrough virtualization mode
      #       0  - Abort Fabric Manager
      #       1  - Disable the NVSwitch and its peer NVSwitch, which reduces P2P bandwidth
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #
      #       In Shared NVSwitch or vGPU based multitenancy mode
      #       0  - Disable partitions that are using the NVSwitch
      #            This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      #       1  - Disable the NVSwitch and its peer NVSwitch,
      #            all partitions will be available but with reduced NVLink P2P bandwidth
      #            Note: This is only effective on DGX A100 and HGX A100 NVSwitch based systems
      NVSWITCH_FAILURE_MODE=0;

      #	Description: Control running CUDA jobs behavior when Fabric Manager service is stopped or terminated
      #	Possible Values:
      #       0  - Do not abort running CUDA jobs when Fabric Manager exits. However new CUDA job launch will fail.
      #       1  - Abort all running CUDA jobs when Fabric Manager exits.
      #            Note: This is not effective on DGX H100 and HGX H100 NVSwitch based systems
      ABORT_CUDA_JOBS_ON_FM_EXIT=1;

      #       Description: Absolute directory path containing Fabric Manager topology files
      #       Possible Values:
      #               A valid directory path string (max length of 256)
      TOPOLOGY_FILE_PATH=nvidiaDriver.fabricmanager + "/share/nvidia-fabricmanager/nvidia/nvswitch";


      #       Description: Absolute directory path containing Fabric Manager's database files
      #       Possible Values:
      #               A valid directory path string (max length of 256)
      DATABASE_PATH=nvidiaDriver.fabricmanager + "/share/nvidia-fabricmanager/nvidia/nvswitch";
    };
  };
```
During rebuild I get the anticipated assertion error.
```
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/gbmn7sq29r2d9249dbkk5yg0fnqlhpsg-nixos/nixos/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /nix/store/gbmn7sq29r2d9249dbkk5yg0fnqlhpsg-nixos/nixos/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '(useFabricmanager -> (! (useSettings || usePersistenced)))' failed

       at /nix/store/gbmn7sq29r2d9249dbkk5yg0fnqlhpsg-nixos/nixos/pkgs/os-specific/linux/nvidia-x11/generic.nix:55:1:

           54| assert useFabricmanager -> fabricmanagerSha256 != null;
           55| assert useFabricmanager -> !(useSettings || usePersistenced);
             | ^
           56|
```
### Expected behavior

Nix should have enabled both fabricmanager and persistenced.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@edwtjo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre532072.81e8f48ebdec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259887
