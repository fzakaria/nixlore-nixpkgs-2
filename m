From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix credentialsFile injection
Date: Thu, 22 Jun 2023 12:54:58 +0000
Message-ID: <235388.c1602586866@nixpkgs.nixlore.dev>
In-Reply-To: <235388@nixpkgs.nixlore.dev>
References: <235388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235388#issuecomment-1602586866
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure with this PR, it will become possible to force the use of `LoadCredentialEncrypted=`:
```nix
{
systemd.services.transmission = {
  serviceConfig = {
    LoadCredential = mkForce "";
    LoadCredentialEncrypted = [ "settings.json:${path/to/settings.json.enc}" ];
  };
};
services.transmission.credentialsFile = "non-null";
}
```

But that's harder to come up with than just:
```nix
{
services.transmission.credentialsFile = "settings.json:${path/to/settings.json.enc}";
}
```

Again, I'm good with this PR as it is, and I'm not asking you more, I'm just thinking out loud ;)
