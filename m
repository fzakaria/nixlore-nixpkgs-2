From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a nixpkgs-unstable-darwin channel
Date: Thu, 24 Dec 2020 07:12:51 +0000
Message-ID: <107466.c750782414@nixpkgs.nixlore.dev>
In-Reply-To: <107466@nixpkgs.nixlore.dev>
References: <107466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107466#issuecomment-750782414
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally every user would be able to choose update criteria themselves instead of only having the choice between the few sets of criteria we offer in the form of channels.

E.g. something like

```nix
let
  jobStatuses = fetchHydra "hydra.nixos.org";
in
{
  updateWhen = with jobStatuses."x86_64-darwin"; unstable && hello && someCriticalPackageThatBreaksSometimes;
}
```

And then their local nixpkgs checkout/channel would only update when those hydra jobs return true or any other logical combination of statuses the user wants. You could plug in the attrNames of environment.systemPackages for example, only allowing an update when the system would actually build successfully, keep a list or whatever you want.

Until we have a better solution like that, I think adding more channels for obvious critera most users of a certain category (e.g. Darwin users) is good enough.  
Besides, channels don't really cost us anything, do they?
