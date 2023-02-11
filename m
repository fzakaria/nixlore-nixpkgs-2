From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Sat, 11 Feb 2023 23:19:55 +0000
Message-ID: <210576.r1294635392@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#pullrequestreview-1294635392
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the advantage of this vs doing it in nix?

```nix
{
  services.github-runners = listToAttrs (map (runnerName:
    {
      name = "${runnerName}-${config.networking.hostName}";
      value = {
        enable = true;
        ephemeral = true;
        replace = true;
        # ...
      };
    }
    runnerNames));
}
```
