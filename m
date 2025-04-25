From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: AuthorizedKeysCommand permissions problem
Date: Fri, 25 Apr 2025 17:10:49 +0000
Message-ID: <94653.c2830977571@nixpkgs.nixlore.dev>
In-Reply-To: <94653@nixpkgs.nixlore.dev>
References: <94653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94653#issuecomment-2830977571
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a workaround, but maybe a bit more integrated (my example is for kanidm ssh integration):

```
{ pkgs, config, ... }:

let
  aKC = "kanidm_ssh_authorizedkeys";
in

{
  services.openssh = {
    authorizedKeysCommand = "/run/wrappers/bin/${aKC} %u";
    authorizedKeysCommandUser = "nobody";
  };

  security.wrappers."${aKC}" = {
    source = "${config.services.kanidm.package}/bin/${aKC}";
    owner = "root";
    group = "root";
  };
}
```
