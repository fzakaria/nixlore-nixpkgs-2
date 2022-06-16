From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to start the gitlab-runner with debug logging ?
Date: Thu, 16 Jun 2022 15:51:17 +0000
Message-ID: <176700.c1157828169@nixpkgs.nixlore.dev>
In-Reply-To: <176700@nixpkgs.nixlore.dev>
References: <176700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176700#issuecomment-1157828169
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used gitlab-runner yet but, from
https://github.com/NixOS/nixpkgs/blob/564cc281688810bc00c5e8311430d14f9e187a5f/nixos/modules/services/continuous-integration/gitlab-runner.nix#L121
and a quote from https://docs.gitlab.com/runner/faq/

> Debug logging can be enabled in the [global section of the config.toml](https://docs.gitlab.com/runner/configuration/advanced-configuration.html#the-global-section) by setting the log_level setting to debug. Add the following line at the very top of your config.toml, before/after the concurrent line:

```nix
{config, pkgs, lib, ...}:
{
  services.gitlab-runner = {
    enable = true;
    configFile = ''
    log_level = "debug"
    '';
  };
}
```

should do the job.

I found that `configFile` option is deprecated so avoid using them, sorry for messing this.
