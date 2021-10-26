From: "zarybnicky" <zarybnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Tue, 26 Oct 2021 10:55:01 +0000
Message-ID: <139621.c951817943@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-951817943
X-GitHub-Login: zarybnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre I'd be interested in your code, even untested. I've been trying out Hasura for a project and while fixing the `-` CDN version is simple as the build process uses the `VERSION` env variable (below), I've been a bit intimidated by the cli-ext bundle to try fixing that part yet.

```
overlay = final: prev: {
  hasura-graphql-engine = prev.hasura-graphql-engine.overrideAttrs (oldAttrs: {
    VERSION = prev.hasura-graphql-engine.version;
  });
};
```
