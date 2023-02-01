From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virtualisation.docker.enableOnBoot = false` does not work
Date: Wed, 01 Feb 2023 16:20:43 +0000
Message-ID: <213974.c1412337714@nixpkgs.nixlore.dev>
In-Reply-To: <213974@nixpkgs.nixlore.dev>
References: <213974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213974#issuecomment-1412337714
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also note that it has been broken for some time, so changing the default for enableOnBoot to true might make sense, since it'll prob confuse users

`enableOnBoot`'s default is already `true` :eyes:
See #21326

> Problem is that wantedBy is set by the systemd service file shipped with docker.

`WantedBy=` in the packaged unit file doesn't actually do anything.
See #81138 and https://discourse.nixos.org/t/disable-a-systemd-service-while-having-it-in-nixoss-conf/12732/3

Note that due to `docker.socket`, `docker.service` will start as soon as you interact with the *socket*, which includes almost every command from the `docker` cli.

Can you elaborate on how you checked whether docker is auto-starting?
Because I can't reproduce what you are describing :(
