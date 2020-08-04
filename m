From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Tue, 04 Aug 2020 20:36:00 +0000
Message-ID: <92106.c668812309@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-668812309
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't figure out what's wrong there, My config works fine:

```
    services.transmission.enable = true;
    services.transmission.settings = {
      download-dir = "/var/lib/transmission/downloads";
      incomplete-dir = "/var/lib/transmission/incomplete";
      incomplete-dir-enabled = true;
      lpd-enabled = true;
      watch-dir = "/var/lib/transmission/watchdir";
      watch-dir-enabled = true;
      rpc-whitelist = "127.0.0.*,192.168.*.*";
    };
    services.transmission.credentialsFile = "/var/lib/secrets/transmission.json";
```

Maybe the `.config` directory doesn't exist?
