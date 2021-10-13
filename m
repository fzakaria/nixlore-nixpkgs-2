From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 13 Oct 2021 23:09:23 +0000
Message-ID: <141400.c942785197@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-942785197
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Improving abathur's functions doesn't solve the discovery problem, which is clearly a thing.
> Is it ready to see mass adoption in Nixpkgs? If it's everywhere, it goes without saying that it is easy to discover. I get a feeling that it should be used everywhere, but I have almost no experience with it, let alone a sense of its maturity.

This is roughly where/why I'm taking it slow and steady at the moment. It's almost entirely solo work that hasn't been shaken vigorously by large numbers of users. I'm uncomfortable with a quick transition from barely-load-bearing-for-contributors to extensively-load-bearing-everywhere (before the NixOS release, at least). 

Eyes/time/hands can improve this situation. The 0.6.* series is pickier about external executables. resholve wants "lore" indicating the presence of exec behavior (provided by new component `binlore`), in which case resholve needs parsing rules to find arguments that'll be exec'd. It works fine for things I've already handled. Outside of that, there's necessary labor to evaluate the source to decide if the exec is incidental or user controlled (or if binlore needs better rules or support for more languages/formats), and then additional labor to write a syntax matcher.

I've been quietly working towards post-NixOS-release objectives, and slipping in bugfix releases as I turn up issues. I'm sitting on several package conversion PRs until after release to make sure there's a long time for them to air out in unstable. I'm currently working on single-sourcing the documentation, because I've been having trouble keeping the existing outputs up-to-date (even with the Nix docs being skeletal).
