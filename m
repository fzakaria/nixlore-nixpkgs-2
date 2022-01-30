From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious: startup fails with local database due to auth failures
Date: Sun, 30 Jan 2022 18:13:26 +0000
Message-ID: <157361.c1025198580@nixpkgs.nixlore.dev>
In-Reply-To: <157361@nixpkgs.nixlore.dev>
References: <157361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157361#issuecomment-1025198580
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, using the PR’s branch as your main channel is not the best option, because it could include unrelated changes that might permanently change state. Using a module from a different nixpkgs version can instead be done by using the `disabledModules` option (see the [NixOS manual](https://nixos.org/manual/nixos/stable/index.html#sec-replace-modules) if you want to know more about it) and importing the specific module from the nixpkgs fork.

In this case the following should work when added to the NixOS configuration (assuming you don’t use flakes):

```nix
{
  imports = [
    "${builtins.fetchTarball "https://github.com/sbruder/nixpkgs/archive/refs/heads/fix-invidious-dynamicuser.tar.gz"}/nixos/modules/services/web-apps/invidious.nix"
  ];
  disabledModules = [ "services/web-apps/invidious.nix" ];
}
```

Please note that this is not a permanent solution, because the URL is not stable (i.e. its contents can change).
