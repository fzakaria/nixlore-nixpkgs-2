From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbixWeb could not connect to a database
Date: Tue, 02 Nov 2021 14:19:07 +0000
Message-ID: <144104.c957678853@nixpkgs.nixlore.dev>
In-Reply-To: <144104@nixpkgs.nixlore.dev>
References: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104#issuecomment-957678853
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's up to end user to decide.

I agree, the user should be given a footgun in this scenario.

> I'd use blocks like this for example:

What you're looking for is:
```nix
{
  services.zabbixWeb.database.passwordFile = pkgs.writeText "footgun.txt" "this-is-my-password";
}
```

> It's pretty annoying to debug.

I bet it was. I'm sorry this issue exists and you ran into it :disappointed:. PR incoming.

Unfortunate (from your perspective, fortunate from other persons perspective) people who commit NixOS module generally agree that adding `password` options is a bad idea. The very first post of https://github.com/NixOS/nixpkgs/issues/102397 includes a number of links if you're interested in hearing the arguments.
