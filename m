From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: add murmur group, don't run as nogroup
Date: Thu, 29 Oct 2020 10:27:39 +0000
Message-ID: <102015.c718609828@nixpkgs.nixlore.dev>
In-Reply-To: <102015@nixpkgs.nixlore.dev>
References: <102015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102015#issuecomment-718609828
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gid was "reserved" anyway because it's equal to the uid, so why not use it? Having it static could be useful in some migration scenarios and for example when generating certs externally and bind mounting them into a container or supplying them via nfs.

For example I generate letsencrypt certs in a container that only runs my authority dns. This enables me to generate certs for other containers with the right uid simply by doing
```
[...]
users.groups.murmur.gid = config.ids.gids.murmur;
security.acme = {
[...]
        certs."mumble.example.com" = {
          dnsProvider = "exec";
          credentialsFile = pkgs.writeText "env" "EXEC_PATH=${dnstool}/bin/update-dns.sh";
          group = "murmur";
        };
[...]
```
