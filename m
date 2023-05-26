From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: 2.7.0 -> 2.8.0
Date: Fri, 26 May 2023 15:09:51 +0000
Message-ID: <233994.c1564538446@nixpkgs.nixlore.dev>
In-Reply-To: <233994@nixpkgs.nixlore.dev>
References: <233994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233994#issuecomment-1564538446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experience of writing flakes for my
computers is limited, but so far I have found a few advantages of the
`inherit` approach.

By explicitly using `inherit` instead of `with`, I can see where the
variables are coming from and control which variable is imported into
the scope, instead of importing the attrset wholesale.

This makes the nix file easier to reason with and helps with static
analysis, such as checking for unbounded variables without actually
evaluating the .

There are also some practical advantages.  For example, I previously had
to write

  myPkg = with pkgs; [ enchant nuspell hunspellDicts.en_US hunspellDicts.de_DE ];

with builtins.attrValues I can now write

  myPkg = builtins.attrValues {
    inherit (pkgs) enchant nuspell;
    inherit (pkgs.hunspellDicts) en_US de_DE;
  };


But I think keeping in the same style with other packages is also a
reasonable goal.  I would give approval for this one.
