From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Mon, 28 Sep 2020 23:43:40 +0000
Message-ID: <97702.c700339972@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-700339972
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, that's the nice thing about the module system, it allows you to specify e.g. attributes multiple times, and it merges the values according to the specified type. E.g. this would work:
```nix
{
  imports = [{
    systemd.tmpfiles.paths."/tmp".d.mode = "1777";
  }];

  systemd.tmpfiles.paths."/tmp".d.age = "10d";
}
```
