From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i2pd module options map to outdated configuration, has no extraConfig or configFile option
Date: Tue, 25 Apr 2023 19:39:24 +0000
Message-ID: <228182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228182
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The options in the i2pd module map to an outdated version of the supported upstream config. For example `ssu2` section is missing from the NixOS module, and `ntcp`-related options are removed upstream but still present in the NixOS module options. The NixOS module also does not provide any `extraConfig` or `configFile` option for manually writing the module config in part or in whole as a workaround.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable and attempt to configure `services.i2pd` with options from [upstream documented configuration options](https://i2pd.readthedocs.io/en/latest/user-guide/configuration/) or [upstream sample configuration](https://github.com/PurpleI2P/i2pd/blob/openssl/contrib/i2pd.conf), for example anything in `ssu2` section

### Expected behavior
Be able to map from NixOS module config options to supported upstream config options, either NixOS specific module options or generic `extraConfig` or `configFile` options.

### Additional context
NixOS module also contains options relating to `ntcp`, removed upstream. Other inconsistencies between NixOS module and upstream config may exist, I have not done an exhaustive comparison.

### Notify maintainers
@edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228182
