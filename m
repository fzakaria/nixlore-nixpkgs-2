From: "ndreas" <ndreas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cfdyndns timer does not start on 20.09
Date: Thu, 01 Apr 2021 08:34:24 +0000
Message-ID: <115336.c811746964@nixpkgs.nixlore.dev>
In-Reply-To: <115336@nixpkgs.nixlore.dev>
References: <115336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115336#issuecomment-811746964
X-GitHub-Login: ndreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround until the service is fixed is to add
```
systemd.services.cfdyndns.startAt = lib.mkForce "*:0/5";
```
to the config.
