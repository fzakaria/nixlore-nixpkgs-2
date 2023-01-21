From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.3.1
Date: Sat, 21 Jan 2023 05:41:07 +0000
Message-ID: <195395.c1399185329@nixpkgs.nixlore.dev>
In-Reply-To: <195395@nixpkgs.nixlore.dev>
References: <195395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195395#issuecomment-1399185329
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shards install` installs the shards, one of which is the bindings generator which has a postinstall script that builds itself. I am not sure if `crystal2nix` does run the postinstall scripts.

On the flatpak - that doesn't have internet access during the build process and shards are cloned manually (instead of using the `shards` tool) - I build the bindings generator manually:

```yaml
- cd lib/gi-crystal && crystal build src/generator/main.cr && cd ../.. && mkdir ./bin && cp lib/gi-crystal/main ./bin/gi-crystal
- ./bin/gi-crystal
```
