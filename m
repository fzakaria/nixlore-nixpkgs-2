From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sslh depends on nscd
Date: Mon, 06 Jun 2022 19:46:07 +0000
Message-ID: <105353.c1147841734@nixpkgs.nixlore.dev>
In-Reply-To: <105353@nixpkgs.nixlore.dev>
References: <105353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105353#issuecomment-1147841734
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally wrote [nscd-wait](https://github.com/helsinki-systems/wait-nscd), this should make it possible to wait for nscd to start, eliminating most races.
Intended use is:
```nix
{
  systemd.services.nscd.ExecStartPost = "${pkgs.wait-nscd}/bin/wait-nscd";
}
```
