From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 30 May 2021 16:45:13 +0000
Message-ID: <119110.c851028103@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-851028103
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command `nixos-option --recursive services.peertube.settings` does not display the necessary parameters to configure the service:
```
services.peertube.settings = «not defined»;
```
I think the current variant of the parameters is optimal.
```
nixos-option --recursive services.peertube
services.peertube.dataDirs = [ ];
services.peertube.database.createLocally = false;
services.peertube.database.host = «error: A definition for option `services.peertube.database.host' is not of type `string'. Definition values:
- In `/home/lf/works/src-nix/nixpkgs/nixos/modules/services/web-apps/peertube.nix': null»;
services.peertube.database.name = "peertube";
services.peertube.database.passwordFile = null;
services.peertube.database.port = 5432;
services.peertube.database.user = "peertube";
services.peertube.enable = false;
services.peertube.enableWebHttps = false;
services.peertube.group = "peertube";
services.peertube.listenHttp = 9000;
services.peertube.listenWeb = 9000;
services.peertube.localDomain = «not defined»;
services.peertube.package = «error: cannot import '/nix/store/h2c6wmpbz1afpja7jnblx9pmq8wg42y3-yarn.nix', since path '/nix/store/6sshcgbd07cwq30bdnnxqmfjk5p6w87f-yarn.nix.drv' is not valid, at /home/lf/works/src-nix/nixpkgs/lib/customisation.nix:119:45»;
services.peertube.redis.createLocally = false;
services.peertube.redis.enableUnixSocket = false;
services.peertube.redis.host = null;
services.peertube.redis.passwordFile = null;
services.peertube.redis.port = 6379;
services.peertube.serviceEnvironmentFile = null;
services.peertube.settings = «not defined»;
services.peertube.smtp.createLocally = false;
services.peertube.smtp.passwordFile = null;
services.peertube.user = "peertube";

```
