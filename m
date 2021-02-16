From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 16 Feb 2021 18:00:56 +0000
Message-ID: <112095.c780016145@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-780016145
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at the hydra job https://hydra.nixos.org/jobset/nixpkgs/staging-next and see if there's any new failing builds which are major (not a great user experience, but can highlight if there is something majorly wrong)

And then personally, I usually rebuild my system pointing at it
```
git checkout staging-next
nixos-rebuild -I nixpkgs=$PWD build
```

and a similar thing for my home-manager setup
```
home-manager -I nixpkgs=$PWD switch
```

I also have another nix file which does the majority of the release constituents.

If you do encounter issues, make an issue or PR targeting staging-next.
