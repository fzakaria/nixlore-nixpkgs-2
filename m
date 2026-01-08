From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 08 Jan 2026 14:21:22 +0000
Message-ID: <216245.c3724099590@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3724099590
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This pr is very useful to me! I have been using this for sudo and kde plasma unlock on my nixos. The current merge conflict is just [release-notes/rl-2605.section.md](https://github.com/NixOS/nixpkgs/pull/216245/files#diff-417feb28ebc7ab0109746fef515d6cccdcd5af5c7386e1ce0b186db9b8e5677b)
> > 
> > 
> > Could you share your config?
> 
> ```
> 
>   services.howdy.enable = true;
>   services.linux-enable-ir-emitter.enable = true;
>   security.pam.services.sddm.howdyAuth = false; # we need password to unlock zfs home
>   security.pam.services.login.howdyAuth = false; # we need password to unlock zfs home
> ```

These two lines should be enough, because sddm reuses the pam of login. BTW, we need login password to unlock kwallet, otherwise we have to enter the password after login.

```nix
  services.howdy.enable = true;
  security.pam.services.login.howdyAuth = false;
```
