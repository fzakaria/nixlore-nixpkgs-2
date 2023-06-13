From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sqitch 1.3.1: Can't locate Algorithm/Backoff/Exponential.pm in @INC
Date: Tue, 13 Jun 2023 08:00:53 +0000
Message-ID: <237321.c1588758256@nixpkgs.nixlore.dev>
In-Reply-To: <237321@nixpkgs.nixlore.dev>
References: <237321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237321#issuecomment-1588758256
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @datafoo Could you please try
> 
> ```shell
> nix build github:johnrichardrinehart/nixpkgs/fix/sqitch-add-algorithm-backoff#sqitchPg && ./result/bin/sqitch
> ```
> 
> from #237371 ?

I use NixOps with flakes to deploy the machine on which I reported the problem. I am not sure of the nix way of testing but here is what I did:

```nix
{
  inputs = {
    nixpkgs = { url = github:NixOS/nixpkgs/nixos-23.05-small; };
    # [...]
    nixpkgsSqitch = {
      url = github:johnrichardrinehart/nixpkgs/fix/sqitch-add-algorithm-backoff;
    };
  };

  outputs = { self, nixpkgs, nixpkgsSqitch, ... }@inputs: {

    nixopsConfigurations.default = {

      inherit nixpkgs;

      defaults = { config, ... }: {
        nixpkgs.overlays = [
          (final: prev: {
            sqitchPg = nixpkgsSqitch.legacyPackages.${prev.system}.sqitchPg;
          })
        ];

        # [...]
      };

      # Machines
      # [...]
    };

  };
}

```

I can see that a new version of Sqitch was built and the test ran successfully:

```log
# journalctl -S 07:48 -u sqitch-cluster.service -u sqitch-myapp-default-profile.service 
Jun 13 07:48:17 myserver systemd[1]: Starting Sqitch deployment for cluster...
Jun 13 07:48:17 myserver systemd[1]: Starting Sqitch deployment for myapp-default-profile...
Jun 13 07:48:18 myserver sqitch-cluster[5980]: Blocked by another instance of Sqitch working on db:pg://postgres@localhost:5432/postgres; waiting 60 seconds...
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]: Adding registry tables to db:pg://postgres@localhost:5432/postgres
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]: Deploying changes to db:pg://postgres@localhost:5432/postgres
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]:   + role/owner ........... ok
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]:   + role/application ..... ok
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]:   + role/eventstore ...... ok
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]:   + database/repo ........ ok
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]:   + database/eventstore .. ok
Jun 13 07:48:18 myserver sqitch-myapp-default-profile[5981]:   + database/readstore ... ok
Jun 13 07:48:18 myserver systemd[1]: Finished Sqitch deployment for myapp-default-profile.
Jun 13 07:48:19 myserver sqitch-cluster[5980]: Adding registry tables to db:pg://postgres@localhost:5432/postgres
Jun 13 07:48:19 myserver sqitch-cluster[5980]: Deploying changes to db:pg://postgres@localhost:5432/postgres
Jun 13 07:48:19 myserver sqitch-cluster[5980]:   + database/postgres.privileges .. ok
Jun 13 07:48:19 myserver systemd[1]: Finished Sqitch deployment for cluster.
```
