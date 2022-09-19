From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Mon, 19 Sep 2022 15:04:57 +0000
Message-ID: <105221.c1251150900@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1251150900
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest fixes I'm getting 

```
Could not initialize Python: could not load runtime python for version 3: Unable to open three library: libdatadog-agent-three.so: cannot open shared object file: No such file or directory
```

Example:

```
/nix/store/6l6zyqy27vq1d1k075jzfv0dd8wslx7z-datadog-agent-7.38.1/bin/agent -c /etc/datadog-agent/datadog.yaml check process_agent
error: Could not initialize Python: could not load runtime python for version 3: Unable to open three library: libdatadog-agent-three.so: cannot open shared object file: No such file or directory
error: Unable to load a check from instance of config 'nginx': Python Check Loader: python is not initialized; Core Check Loader: Check nginx not found in Catalog
error: Unable to load the check: unable to load any check from config 'nginx'
error: Unable to load a check from instance of config 'apm': Python Check Loader: python is not initialized; Core Check Loader: Check apm not found in Catalog
error: Unable to load the check: unable to load any check from config 'apm'
error: Unable to load a check from instance of config 'process_agent': Python Check Loader: python is not initialized; Core Check Loader: Check process_agent not found in Catalog
error: Unable to load the check: unable to load any check from config 'process_agent'
error: Unable to load a check from instance of config 'winproc': Python Check Loader: python is not initialized; Core Check Loader: Check winproc not found in Catalog
error: Unable to load the check: unable to load any check from config 'winproc'

Error: could not load process_agent:
* Core Check Loader: Check process_agent not found in Catalog
* Python Check Loader: python is not initialized
Error: no valid check found
```
