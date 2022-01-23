From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk: use sparse checkouts for smaller downloads
Date: Sun, 23 Jan 2022 21:01:16 +0000
Message-ID: <156342.rc790330641@nixpkgs.nixlore.dev>
In-Reply-To: <156342.patch.f8832996d883@nixpkgs.nixlore.dev>
References: <156342@nixpkgs.nixlore.dev> <156342.patch.f8832996d883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156342#discussion_r790330641
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -96,6 +97,23 @@ let
>          maintainers = with maintainers; [ mathnerd314 emily ];
>        };
>      };

 > Tested using a NixOS test in NickCao@2cb96de to check that it renders correctly

I think you might as well add the test to this PR, easier to keep track of it that way.

According to [the manual](https://nixos.org/manual/nixpkgs/stable/#ssec-nixos-tests-linking) it should be
```
  passthru.tests = {
    noto-fonts = nixosTests.noto-fonts;
  };
```
