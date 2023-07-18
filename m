From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: ignore redundant fallbackToPassword (systemd-initrd)
Date: Tue, 18 Jul 2023 17:57:37 +0000
Message-ID: <195758.c1640696895@nixpkgs.nixlore.dev>
In-Reply-To: <195758@nixpkgs.nixlore.dev>
References: <195758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195758#issuecomment-1640696895
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe make it a warning?

It's not really about whether its a warning or not, its that this specific check is literally wrong and andersk tried to communicate that in the original pull request while everyone was defending a version of the check that did the opposite of what it actually does. **It currently throws an assert when you set `fallbackToPassword` to the behaviour that actually happens** - which to bring an example would be like the module system asserting if you tried to merge 2 config options with the same value but one is `mkForce`'d - and then lovesegfault pushed it through also seemingly thinking its only about whether it should be a warn or assert. 

In the current version if you move to systemd stage1 this check will tell you to get rid of an option because it is already implied opening yourself up to end with an unbootable system if later down the road you revert back from systemd stage1 (e.g. because you ran into a bug). Then you will also learn the hard way that, in case you set it, nofail will do nothing for your luks devices in normal stage1 and lets hope you havent cleared the previous generation yet. 

The check should, for as long as `fallbackToPassword` does nothing with systemd-stage1, *warn* on when you set `fallbackToPassword` to `false` with systemd-stage1 (because it will silently be ignored, again, this is the only case that currently passes the assert) and do nothing on `true` because the behaviour exhibited is what you configured. We also pretty much are now mandated to flip the default when systemd-stage1 is enabled if we ever make `fallbackToPassword` actually have an effect there, precisely because of the people it would otherwise potentially leave unbootable if we change the default of a boot relevant setting we forced them to rely on an implicit default.

In the meantime for those who land here, consider conditionally setting the option on your devices like 
```nix
{
  boot.initrd.luks.devices."foo".fallbackToPassword = lib.mkIf (!config.boot.initrd.systemd.enable) true;
}
```
instead of deleting it from your config, in case you revert back to non-systemd stage1, forget to re-add that option and will be left unbootable if your key is unavailable.
