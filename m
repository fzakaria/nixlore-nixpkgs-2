From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ng webserver not working
Date: Tue, 14 Sep 2021 09:20:13 +0000
Message-ID: <137558.c918972493@nixpkgs.nixlore.dev>
In-Reply-To: <137558@nixpkgs.nixlore.dev>
References: <137558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137558#issuecomment-918972493
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `[WARNING] Worker with pid 5274 was terminated>` seems to be cut off, is there something useful in there?

Consuming files works fine for me, but I’m setting the user instead of `consumptionDirIsPublic`:
```nix
  services.paperless-ng = {
    enable = true;
    user = "sebi";
    consumptionDir = "/home/sebi/paperless";
  };
```

Maybe that makes a difference if the parent directories are not accessible by the consume service.
