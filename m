From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 04 Jan 2023 11:02:57 +0000
Message-ID: <205526.r1235704159@nixpkgs.nixlore.dev>
In-Reply-To: <205526@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#pullrequestreview-1235704159
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice work!

- Switching an existing runner configuration (which does not set `workDir`) to this PR works as before.
- Also works nicely with configurations which use an additional `StateDirectory=` as `workDir` (to let systemd take care of creating the directory):

  ```nix
  { config, lib, ... }:
  let
    # Create `n` runners with the same attribute set. Calls `f` with the current index
    createRunners = n: f: lib.listToAttrs (map (i: lib.nameValuePair (toString i) (f i)) (lib.range 1 n));
  in
  {
    services.github-runners = createRunners 4 (index: {
      name = "${config.networking.hostName}-${toString index}";
      enable = true;
      tokenFile = "/secrets/github-runner.token";
      url = "https://github.com/yaxitech";
      ephemeral = true;
      replace = true;
      # Use an additional `StateDirectory=` as `workDir`
      serviceOverrides.StateDirectory = [
        "github-runner/${toString index}"
        "github-runner-work/${toString index}"
      ];
      workDir = "%S/github-runner-work/${toString index}";
    });
  }
  ```

Reviewed-by: veehaitch <veehaitch@users.noreply.github.com>
