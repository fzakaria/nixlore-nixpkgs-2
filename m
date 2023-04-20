From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add assertion for only allowing one sidekiq scheduler queue
Date: Thu, 20 Apr 2023 17:12:43 +0000
Message-ID: <225005.c1516677321@nixpkgs.nixlore.dev>
In-Reply-To: <225005@nixpkgs.nixlore.dev>
References: <225005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225005#issuecomment-1516677321
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to work as intended. Test values are from the example.

```
# cat mastodon.nix | grep sidekiqProcesses -A17
    sidekiqProcesses = {
      all = {
        jobClasses = [ ];
        threads = null;
      };
      ingress = {
        jobClasses = [ "ingress" ];
        threads = 5;
      };
      default = {
        jobClasses = [ "default" ];
        threads = 10;
      };
      push-pull = {
        jobClasses = [ "push" "pull" ];
        threads = 5;
      };
    };
# nixos-rebuild switch
building Nix...
building the system configuration...
error:
       Failed assertions:
       - There must be one and only one Sidekiq queue in services.mastodon.sidekiqProcesses with jobClass "scheduler".
(use '--show-trace' to show detailed location information)
```
