From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Thu, 06 May 2021 06:47:40 +0000
Message-ID: <113589.c833272682@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-833272682
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I've found a fix. Setting `networking.firewall.checkReversePath = "loose"` will allow connection.
> @thefloweringash As you were the last one to edit the firewall module, I'm pinging you: Is there a security implication if this module sets reverse path filtering to `loose`?

There's precedent for disabling this when it breaks vpn modules, see [wg-quick][]. I don't want to make strong claims about security here. The reverse path filter is a security feature so disabling it necessarily affects security. If what wg-quick does is ok, then it should be ok here too.

[wg-quick]: https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/services/networking/wg-quick.nix#L307-L309
