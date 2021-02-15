From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nexcloud in vhost root and ACME don't work together
Date: Mon, 15 Feb 2021 09:34:34 +0000
Message-ID: <113027.c779092003@nixpkgs.nixlore.dev>
In-Reply-To: <113027@nixpkgs.nixlore.dev>
References: <113027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113027#issuecomment-779092003
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau can you confirm that this fixes the issue for you? If so, I'd merge+backport.

Just in case you didn't know - you can do

``` nix
{
  disabledModules = [ "services/web-apps/nextcloud.nix" ];
  # where `mynextcloud.nix` is the `nextcloud.nix` from the PR's branch
  imports = [ mynextcloud.nix ];
}
```
