From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Fri, 23 Jun 2023 20:33:14 +0000
Message-ID: <238739.c1604917335@nixpkgs.nixlore.dev>
In-Reply-To: <238739@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#issuecomment-1604917335
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested it with some care. On my machine, concatenating the licenses adds some 10% time to the evaluation of `scheme-full`, which is already quite slow (3.5s).

That's really interesting. On my machine, the increase is only about 1.5% on average when evaluating 100 times, with visually larger run-to-run variances:
```
❯ for i in {1..100}; do NIX_SHOW_STATS=1 nix-instantiate -A texlive.combined.scheme-full |& tail -n +3 | jq .cpuTime >> stats-with-meta; done
❯ git checkout @~
HEAD is now at 030ba16f5c5 Merge pull request #238698 from r-ryantm/auto-update/oh-my-zsh
❯ for i in {1..100}; do NIX_SHOW_STATS=1 nix-instantiate -A texlive.combined.scheme-full |& tail -n +3 | jq .cpuTime >> stats-without-meta; done
❯ paste -sd+ stats-without-meta | bc
144.6777937412261968
❯ paste -sd+ stats-with-meta | bc
146.8613368272781378
❯ bc -l <<< "146.8613368272781378 / 144.6777937412261968"
1.01509245496207574861
```
(https://gist.github.com/apfelkuchen6/7f0bb8ba3f9bb195c0a8661e21826880)

I agree that 10% slowdown is too much for a (mostly) cosmetic change, even if it only occurs with some setups.

> I think the benefits do not justify the cost after all – once each package has its license, Nix will block the evaluation if there are unfree packages (which will become possible if/when we add tlcontrib to the repository). So lifting the licenses up to the combined outputs seems unnecessary.

I still think that we should at least add some licensensing information to the combined schemes `texlive.combined.scheme-{full,medium,infraonly,context,basic}`. These actually end up in the channel metadata and on search.nixos.org. I don't think not having any licensing information there is acceptable, but a generic `licenses.free` should suffice. Now that we have the licensing information of the constituents available, we could also pre-generate the combined license lists for the schemes and hardcode them. What do you think?

There are some packages in nixpkgs with a lot of licensses (for example [labplot](https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=labplot)), but nothing with as many licenses as texlive.combined.scheme-full. The complete license list should look somewhat like this on search.nixos.org:

![licenses](https://github.com/NixOS/nixpkgs/assets/73002165/41547741-d1a5-413b-be92-fad1c19fe990)
