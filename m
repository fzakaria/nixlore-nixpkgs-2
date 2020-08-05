From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the permissions for the datadog-agent need to be modifiable
Date: Wed, 05 Aug 2020 21:25:31 +0000
Message-ID: <91649.c669520121@nixpkgs.nixlore.dev>
In-Reply-To: <91649@nixpkgs.nixlore.dev>
References: <91649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91649#issuecomment-669520121
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it might be easier to just do
```nix
{
  services.datadog-agent = { /* whatever */ };
  systemd.services.datadog-agent.serviceConfig = {
    # Either this (but results in an unused datadog user)
    User = "root";
    Group = "root";
    # Or this
    SupplementaryGroups = [ "myorg" ];
    # Or maybe this?
    InaccessiblePaths = [ "/run/user" ];
  };
}
```

This works because the module system merges all definitions (the one from your config and from this module) of `systemd.services.datadog-agent`.
