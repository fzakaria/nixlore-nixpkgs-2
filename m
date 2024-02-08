From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: init at unstable-2023-09-07 WIP
Date: Thu, 08 Feb 2024 05:08:16 +0000
Message-ID: <253717.c1933372135@nixpkgs.nixlore.dev>
In-Reply-To: <253717@nixpkgs.nixlore.dev>
References: <253717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253717#issuecomment-1933372135
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working Nix package for Gossip 0.9.0, but it uses upstream's dep package rather than building from source; I didn't want to deal with Rust.

The underlying GUI system makes heavy use of dynamically-loaded libraries, which leads to the _opening library failed_ errors when the libraries can't be found. I'm using the `runtimeDependencies` attribute of `autoPatchelfHook` to make the necessary libraries available at runtime. See https://github.com/emmanuelrosa/erosanix/blob/master/pkgs/gossip/default.nix#L18
