From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Wed, 22 Jun 2022 07:29:26 +0000
Message-ID: <178441.c1162749499@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#issuecomment-1162749499
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac I think we should only keep the front-end as a `passthru` attribute, I don't think it makes much sense to have it as an actual package in nixpkgs but it would still allow overriding thusly (approximately? not tested):

```nix
self: super:
{
  woodpecker-server = super.woodpecker-server.override {
    woodpecker-frontend = super.woodpecker-server.passthru.woodpecker-frontend.override {
      # Override here
    };
  };
}
```
