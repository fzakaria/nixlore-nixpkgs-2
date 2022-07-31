From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.netlify: 0.4.0 -> 0.6.12
Date: Sun, 31 Jul 2022 03:24:51 +0000
Message-ID: <140460.c1200339968@nixpkgs.nixlore.dev>
In-Reply-To: <140460@nixpkgs.nixlore.dev>
References: <140460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140460#issuecomment-1200339968
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 

This provider seems like it is unmaintained as it hasn't been updated since this PR and currently it doesn't build with go 1.18 on darwin.

https://github.com/AegirHealth/terraform-provider-netlify

https://github.com/NixOS/nixpkgs/blob/e30abcd5d74648ffe676337fc0abea33377d2c4a/pkgs/applications/networking/cluster/terraform-providers/default.nix#L67

When go 1.17 is EOL in a couple of months I'm planning on removing any providers that don't build on all platforms as I don't think having the code to mark them broken by platform and filter them from `terraform-full` is worth the hassle when it is only a couple of problematic providers out of ~140, easier to drop them and we re-add them later if they get fixed.

In this case we are using this provider in the nixos.org config so I can't just drop it outright. We could patch it but given it seems unmaintained that doesn't seem like a long term solution. Not sure what the best way forward is?
