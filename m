From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Wed, 16 Mar 2022 20:54:40 +0000
Message-ID: <156533.c1069622973@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1069622973
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you explain the example for systemd a bit?

Would this allow something like:

```
let
  units = {
    options = {
      units = mkOption { ... };
    };
    config = { ... };
  };
in
{
  options = {
    boot.systemd = mkOption {
      type = types.submoduleWith {
        modules = [ units services mounts ... ];
      };
    };
  };
}
```

(That would be amazing)
