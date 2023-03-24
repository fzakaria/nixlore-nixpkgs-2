From: "ketzacoatl" <ketzacoatl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog-agent does not include integration/plugins
Date: Fri, 24 Mar 2023 18:50:02 +0000
Message-ID: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932
X-GitHub-Login: ketzacoatl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Installing the `datadog-agent` does not include the agent's standard integrations/plugins

This is a continuation of the topic from the initial "upgrade datadog-agent to v7" ticket - see https://github.com/NixOS/nixpkgs/issues/105221 for details on that.

The `datadog-agent` is a metrics and log collection agent intended to run on linux systems for use with datadoghq.com's paid service. On other linux distributions, installing the datadog-agent includes the integration/plugin code, there is no separate install for those, or post-install steps to install the plugins (only config to activate/configure them).

### Steps To Reproduce

Configure the `datadog-agent` in `configuration.nix`, and add some extra integration, such as the docker integration. `nixos-rebuild switch` and look at the `datadog-agent` installed, the plugins are not available. You should see logs from the agent about those.

```
  services.datadog-agent = {
    apiKeyFile = "/etc/datadog-agent/apiKey.conf";
    enable = true;
    tags = [
      "foo:bar"
    ];
    logLevel = "INFO";
    enableLiveProcessCollection = true;
    extraConfig = {
      # Logs
      logs_enabled = true;
      logs_config = {
        use_port_443 = true;
        container_collect_all = true;
        use_http = true;
        use_compression = true;
        compression_level = 6;
      };
      # Listeners to pull data from Docker
      listeners = [
        {
          name = "docker";
        }
      ];
      config_providers = [
        {
          name = "docker";
          polling = true;
        }
      ];

    };
  };
```

### Expected behavior

When configuring the datadog-agent, the standard integrations/plugins (docker, nginx, apache, postgres, etc, etc) should be installed and available to the agent if the agent is configured to use them.

### Additional context

* https://github.com/DataDog/integrations-core
* https://github.com/DataDog/integrations-extras

```
datadog-agent.service: Consumed 2h 9min 42.950s CPU time, received 573.1M IP traffic, sent 11.8G IP traffic.
Starting Datadog agent monitor...
Started Datadog agent monitor.
2023-03-03 15:40:09 UTC | CORE | ERROR | (pkg/util/version_history.go:80 in logVersionHistoryToFile) | Cannot write json file: /opt/datadog-agent/run/version-history.json open /opt/datadog-agent/run/version-history.json: no such file or directory
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'apm': Core Check Loader: Check apm not found in Catalog
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'apm'
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'docker': Core Check Loader: Check docker not found in Catalog
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'docker'
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'process_agent': Core Check Loader: Check process_agent not found in Catalog
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'process_agent'
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'winproc': Core Check Loader: Check winproc not found in Catalog
2023-03-03 15:40:10 UTC | CORE | ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'winproc'
2023-03-03 15:40:11 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found
2023-03-03 15:40:26 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found
2023-03-03 15:40:41 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found 
2023-03-03 15:40:56 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found
2023-03-03 15:41:11 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found
2023-03-03 15:41:26 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found
2023-03-03 15:41:41 UTC | CORE | ERROR | (pkg/collector/worker/check_logger.go:68 in Error) | check:container | Error running check: cannot list containers from metadata store, container metrics will be missing, err: \"container\" not found
```

### Notify maintainers

@thoughtpolice, @domenkozar, @rvl, @viraptor

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222932
