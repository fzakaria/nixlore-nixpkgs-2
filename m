From: "actionshrimp" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Fri, 09 Dec 2022 09:28:48 +0000
Message-ID: <105221.c1344065624@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1344065624
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the first part of the error around `libdatadog-agent-three.so` with [this commit](https://github.com/actionshrimp/nixpkgs/commit/845e54e94b4bfba4b99ce636f35415e4d5d86d08) from [this PR](https://github.com/NixOS/nixpkgs/pull/205267), but it looks like there are still a few issues with the python environment that the agent is given:

```
ERROR | (pkg/collector/embed_python.go:19 in pySetup) | Could not initialize Python: could not initialize rtloader: could not import base class: No module named 'datadog_checks.checks'
ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'apm': Python Check Loader: unable to import module 'apm': No module named 'apm'; Core Check Loader: Check apm not found in Catalog
ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'apm'
ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'process_agent': Python Check Loader: unable to import module 'process_agent': No module named 'process_agent'; Core Check Loader: Check process_agent not found in Catalog
ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'process_agent'
ERROR | (pkg/collector/scheduler.go:201 in getChecks) | Unable to load a check from instance of config 'winproc': Python Check Loader: unable to import module 'winproc': No module named 'winproc'; Core Check Loader: Check winproc not found in Catalog
ERROR | (pkg/collector/scheduler.go:248 in GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'winproc'
```

Inspecting the `site-packages` of the built python env built by [`integrations-core.nix`](https://github.com/NixOS/nixpkgs/blob/845e54e94b4bfba4b99ce636f35415e4d5d86d08/pkgs/tools/networking/dd-agent/integrations-core.nix#L93-L100), it seems like the necessary python modules needed haven't made it in there for some reason, but I'm not quite sure why.
