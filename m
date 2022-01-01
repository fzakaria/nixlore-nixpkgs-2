From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform-provider-libvirt: Provider "libvirt" not available for installation
Date: Sat, 01 Jan 2022 01:10:02 +0000
Message-ID: <103840.c1003479201@nixpkgs.nixlore.dev>
In-Reply-To: <103840@nixpkgs.nixlore.dev>
References: <103840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103840#issuecomment-1003479201
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`terraform` plugins shouldn't be added to `systemPackages` or similar, they need to be specified as part of `terraform` so they are wrapped correctly.

```nix
terraform.withPlugins (p: [ p.libvirt ])
```
