From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: support --force-device-scale-factor for high-DPI displays
Date: Mon, 28 Sep 2020 09:08:52 +0000
Message-ID: <98350.c699882470@nixpkgs.nixlore.dev>
In-Reply-To: <98350@nixpkgs.nixlore.dev>
References: <98350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98350#issuecomment-699882470
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has introduced some inconveniencies:

- We now have `spotify-unwrapped` tracked on repology: https://repology.org/project/spotify-unwrapped/versions#nix_unstable
- If using `allowedUnfreePredictae`, we no need two entries (`spotify` and `spotify-unwrapped`).

Those could be fixed (maybe by not exposing `-unwrapped` in all-packages and moving `meta` to the wrapper).

Now slightly off-topic, but I'm still a bit unconvinced why we need a spotify specific wrapper in the first place. Wouldn't something like a library function for convenient, declarative wrapping be better?

```nix
environment.systemPackages = with pkgs; [
  (wrapbin spotify "/bin/spotify" "--force-device-scale-factor 42")
]
```
