From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 04:35:55 +0000
Message-ID: <167388.rc933739195@nixpkgs.nixlore.dev>
In-Reply-To: <167388.rc933727593@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.rc933727593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933739195
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -334,6 +334,78 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  toLibconfig = { }:

I can't do stuff right now but I've been using this with [my Nix module](https://github.com/ckiee/nixfiles/blob/0ac57655f15500051736923287ca55f3c84b65e5/modules/logiops.nix#L14) and it's been working quite nicely for a while (excluding issues on wake from suspend occasionally). Here's the [`logid.conf`](https://i.ckie.dev/J0qoyzt.cfg).

> This can't currently generate valid config for the example. :(

It should be able to if you dare to manually convert hex to decimal (as seen in my link above)

> The libconfig implementation won't be good enough for users.

It's been good enough for me and that's why I'm here to share it. I'll apply your patch soon but I wrote just enough to have it work for me and I do not care about spec compliance as long as I'm not doing [anything surprising](https://en.wikipedia.org/wiki/Principle_of_least_astonishment). 

> This seems like a place nix the language isn't suitable on it's own. Alternatives?

Then I can't just do this:

```
ckie@cookiemonster ~/git/nixfiles -> c eval 'nodes.'$(hostname)'.config.services.logiops.settings.devices' | head -n5
[
  {
    "buttons": [
      {
        "action": {
```

Or override a value for a specific system.
