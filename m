From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Mon, 21 Dec 2020 02:10:03 +0000
Message-ID: <107302.c748717577@nixpkgs.nixlore.dev>
In-Reply-To: <107302@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#issuecomment-748717577
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change requires the following in `~/.docker/config.json` to make it work for me:

```json
{
    "experimental": "enabled",
    "cliPluginsExtraDirs": [
        "/Users/ivan/.nix-profile/libexec/docker/cli-plugins"
    ]
}
```

Here `/User/ivan` is my `$HOME` on macOS.

Ideally I'd like it to work outside of the box, but even the following patch doesn't do the trick:

* https://github.com/bobrik/docker-ce/commit/a03bb6bdfdf115951fbff023cc615270a661af3c.patch

I'd love some pointers on how things like that are supposed to work with Nix.
