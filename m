From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Mon, 21 Feb 2022 00:58:03 +0000
Message-ID: <152162.c1046370624@nixpkgs.nixlore.dev>
In-Reply-To: <152162@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#issuecomment-1046370624
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general I am in favor of doing this, but I'm really uncomfortable with the idea of stream editing Nix code like this, especially if we later want to run this automatically without human attendance.
> 
> Therefore, I'd like to evaluate the possibility of migrating our aliases to a machine-readable format (JSON, YAML, TOML, whatever) so that our script can safely run 

i'd prefer a json file imported with `importJSON`

```json
{
    "letsencrypt": {
        "points-to": "certbot",
        "added": "2016-05-14",
        "expiry": "2018-01-01",
        "throw": false,
    }
}
```

however if we had to do throw logic withing evaluation then the nixpkgs eval would become slower, which we definitely should avoid.
