From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound config emitted with wrong order of keys
Date: Sat, 12 Jun 2021 09:11:36 +0000
Message-ID: <124780.c860025839@nixpkgs.nixlore.dev>
In-Reply-To: <124780@nixpkgs.nixlore.dev>
References: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780#issuecomment-860025839
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BigValen @jasoncarr0 What you are describing is a different issue and stems from wrong configuration on your end. You will have to nest your `forward-zone` within `server` inside the settings.
```nix
{
  services.unbound.settings.server = {
    forward-zone = "...";
  };
}
```
I think the module should run [`unbound-checkconf`](https://www.nlnetlabs.nl/documentation/unbound/unbound-checkconf/) on the generated config to catch these errors at build time.
