From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: use one line per IP in /etc/hosts
Date: Wed, 02 Jun 2021 01:23:49 +0000
Message-ID: <119236.c852638295@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236#issuecomment-852638295
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I was able to get this working correctly by removing `/etc/hosts` entirely:

```nix
{
  networking.hostFiles = mkForce [];
}
```

Is there a good reason why we're even filling `/etc/hosts`, given that there's `nss-myhostname`, which Does The Right Thing?

A quirk I ran into with this setup is that PTR queries for the machine's public IP address return only the hostname, but I think this might be a bug with `networkd`, and it's trivially fixable by adding the FQDN to `hostFiles`.
