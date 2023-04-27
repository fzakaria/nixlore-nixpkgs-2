From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent does not include integration/plugins
Date: Thu, 27 Apr 2023 09:08:04 +0000
Message-ID: <222932.c1525207268@nixpkgs.nixlore.dev>
In-Reply-To: <222932@nixpkgs.nixlore.dev>
References: <222932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222932#issuecomment-1525207268
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like setuptools wasn't building the `base` and `checks` modules.
https://github.com/NixOS/nixpkgs/pull/228478 and https://github.com/sandydoo/nixpkgs/tree/fix/datadog-integrations should fix the integrations.

Datadog is planning on dropping setuptools, so we should switch over to pyproject. The blocker is that there are a number of missing dependencies that aren't on nixpkgs yet, but I've started working on that.

@ketzacoatl, the Docker integration was rewritten in Go and is now built together with the `datadog-agent`. You can enable it with:

```nix
{
  services.datadog-agent = {
    enable = true;
    package = pkgs.datadog-agent.override {
      extraTags = [ "docker" ];
    };
  };
}
```

I have no idea why they're now called `tags` 🤷 

> When configuring the datadog-agent, the standard integrations/plugins (docker, nginx, apache, postgres, etc, etc) should be installed and available to the agent if the agent is configured to use them.

Yeah, we need to rethink how these integrations are enabled. Now that some of them are part of the `datadog-agent`, it's become quite a pain to set up.
