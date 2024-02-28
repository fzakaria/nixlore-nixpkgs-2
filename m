From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Opening Tor Browser twice results in an error and unusable window
Date: Wed, 28 Feb 2024 21:06:38 +0000
Message-ID: <243605.c1969917149@nixpkgs.nixlore.dev>
In-Reply-To: <243605@nixpkgs.nixlore.dev>
References: <243605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243605#issuecomment-1969917149
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to launch multiple instances of Tor Browser when using different profiles.

```console
# to create profiles
tor-browser --profilemanager

# to launch
tor-browser -P ~/.tor\ project/firefox/my-profile
tor-browser -P ~/.tor\ project/firefox/other-profile
```

---

I have a home-manager module for Firefox, Tor Browser & Mullvad Browser based on home-manager's own Firefox module that allows you to manage profiles via Nix:
https://gitlab.com/felschr/nixos-config/-/blob/main/home/modules/firefox

It's exposed via the [flake](https://gitlab.com/felschr/nixos-config/-/blob/e60d1ebeb032f5d727f96c41fd3ed59b8c7ffd3c/flake.nix#L102-104) and [here](https://gitlab.com/felschr/nixos-config/-/blob/e60d1ebeb032f5d727f96c41fd3ed59b8c7ffd3c/home/browsers/mullvad-browser.nix) is my example config for Mullvad Browser.
