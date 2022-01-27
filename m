From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Thu, 27 Jan 2022 15:19:12 +0000
Message-ID: <156858.c1023323098@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1023323098
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your input

This change stems from the surprise that I felt went I found polkit on headless servers that didn't need any privilege elevation in the first place, so improving the overall dependency handling in NixOS was the idea here.

> And further, splitting off pkexec still helps people who do want polkitd but don't need pkexec

People are already in a position to remove setuid from pkexec, if they want to. It just might not be very discoverable.

```nix
{
  security.wrappers.pkexec.setuid = mkForce false;
}
```
