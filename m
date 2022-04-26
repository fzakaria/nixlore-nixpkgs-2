From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.2.4 -> 4.2.5
Date: Tue, 26 Apr 2022 03:13:08 +0000
Message-ID: <170025.c1109256566@nixpkgs.nixlore.dev>
In-Reply-To: <170025@nixpkgs.nixlore.dev>
References: <170025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170025#issuecomment-1109256566
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are a number of manual steps you took in this PR, right? Can we document this somehow? The next time someone updates this package it will be very confusing if we don't.

In addition to your steps, I did the following steps after yours, but not sure why they are necessary here. It looks like it worked for you a number of times.
* Remove the extension `-x86_64-linux` from the `nokogiri` gem listed in the file `Gemfile.lock`
* In the `PLATFORMS` section of the file `Gemfile.lock`, replace `x86_64-linux` with `ruby`
* Go to https://rubygems.org/gems/nokogiri/versions and download the needed package of the `nokogiri` gem manually using `nix-prefetch-url` (so that the hash is printed). Important note: Look for the version (here 1.11.7) and then make sure to use that package which isn't specific for any platform. Then, replace the hash of the `nokogiri` gem listed in `gemset.nix` with that one which is printed by `nix-prefetch-url`.
