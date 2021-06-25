From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Fri, 25 Jun 2021 22:35:39 +0000
Message-ID: <107654.c868866149@nixpkgs.nixlore.dev>
In-Reply-To: <107654@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#issuecomment-868866149
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @mweinelt been a while, but i finally got around to fix this. seems to work now, but I will create some tests probably tomorrow as well.

I use this to test for now:
```nix
{ pkgs, config, lib, ... }:

{
  services.matrix-registration = {
    enable = true;
    credentialsFile = ./secrets;
  };

  services.matrix-synapse = {
    enable = true;
    database_type = "sqlite3";
    registration_shared_secret = "testsecret";
  };
}
```
and a secrets file that looks like this:
```
registration_shared_secret=testsecret
```

then test that setup with
```console
# matrix-registration generate
$ curl -X POST \
     -F 'username=test' \
     -F 'password=verysecure' \
     -F 'confirm=verysecure' \
     -F 'token=theTokenIJustGenerated' \
     http://localhost:5000/register
```

(the mounting errors seemed to have disappeared themselves, so that was probably not my mistake ^^)
