From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 20:37:05 +0000
Message-ID: <153386.c1005152466@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005152466
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really see what has changed since [NixOS/nix#904](https://github.com/NixOS/nix/issues/904)

The use cases are different. At that time, the builtins always defaulted to different things with no way to set the derivation name.
So, in the use case of being able to use many methods to pull down a resource and only maintain one sha256, then you had 0 options.

This is still do-able, you just have to "know" to add `name = "source";` to the attr set.

```
$ nix-instantiate -E --eval 'builtins.fetchTarball { url = "https://github.com/jonringer/nix-template/archive/refs/tags/v0.2.0.tar.gz"; }'
"/nix/store/mw6y1nrx1rj7cnhkc5h2bkkrgwhr45jp-source"

$ nix-instantiate -E --eval '(builtins.fetchGit { url = "git@github.com:jonringer/nix-template.git"; ref = "refs/tags/v0.2.0"; }).outPath'
"/nix/store/mw6y1nrx1rj7cnhkc5h2bkkrgwhr45jp-source"

[12:25:57] jon@jon-desktop /home/jon/projects/nixpkgs (avoid-fetchfromgithub-footgun)
$ nix-instantiate -E --eval '(with import ./. { }; fetchFromGitHub { name = "source"; owner = "jonringer"; repo = "nix-template"; rev = "v0.2.0"; sha256 = "sha256-5CIGxm9LJ5GGUM2D2tZxzMsNlWIlfTWCVzyM/VNh15I="; }).outPath'
"/nix/store/mw6y1nrx1rj7cnhkc5h2bkkrgwhr45jp-source"
```

Of the potential use cases where `urls` could be used, there's only 18 files which have both `urls` and `fetchFromGitHub` in the same file. I inspected the 18 files, and 0 of which use `fetchFromGitHub` as one of many urls.

```
$ rg fetchFromGitHub -l -0 | xargs -0 rg urls -l | wc -l
18
```

In other words, with the current state of Nixpkgs; there are 0 instances where having fetchFromGitHub defaulting to "source" is providing value to a user.

Edit:
Also, with the advent of more stable available urls (e.g. github); the usefulness of being able to specify many urls has decreased. `urls` is very nice when there are many mirrors, and the likelihood of a particular url not being available is high. However, with github, this is largely not the case anymore, which is why there's 0 instances of "fallback urls" being used in conjunction with github (and maybe gitlab? didn't check).
