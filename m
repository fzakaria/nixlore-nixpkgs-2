From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: Permissions in systemd service make it difficult to use UNIX sockets
Date: Thu, 07 Jul 2022 03:59:28 +0000
Message-ID: <177284.c1177034867@nixpkgs.nixlore.dev>
In-Reply-To: <177284@nixpkgs.nixlore.dev>
References: <177284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177284#issuecomment-1177034867
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{
  # mkForce is your friend
  systemd.services.miniflux.serviceConfig.RuntimeDirectoryMode = lib.mkForce "0755";
}
```
