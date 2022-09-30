From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Fri, 30 Sep 2022 17:33:24 +0000
Message-ID: <192671.c1263837376@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1263837376
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be a fan of having some default configuration that matches our default sudo configuration, or maybe have a nice little option for it, at least?

maybe?
```nix
{
security.please = {
  enable = true;
  wheelAsRoot.enable = true;
  wheelAsRoot.withoutPassword = true;
  settings = {
    # to be merged with a default setting if `wheelAsRoot` is enabled
  };
};
}
```

This is the commit I added, for now, just to get something going (of course I could've added this in my local config, and I didn't actually wire up an option): https://github.com/colemickens/nixpkgs/commit/2f09ba425d5889ce0de5884bbe00d7cc7aee0574

My feedback could also easily be addressed in a follow-up PR.
