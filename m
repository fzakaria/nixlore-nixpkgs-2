From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Thu, 01 Apr 2021 12:25:02 +0000
Message-ID: <102547.c811870447@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-811870447
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb Your pipewire is not up to date, and there has been a lot of changes to the config both upstream and in the way the nixos module handles it in the past couple of versions so most likely your config is broken. Actually I remember coming across a similar problem while packaging 0.3.24. You can try your luck with overriding the `PIPEWIRE_DEBUG` environment variable and checking the logs from the pipewire daemon.

Most likely you are overriding something that gets replaced rather than merged with the defaults and as a result your config is missing some required options. Hard to say without seeing the relevant part of your configuration.nix though. #118154 should improve the situation.
