From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Thu, 09 Sep 2021 07:46:02 +0000
Message-ID: <136931.c915845782@nixpkgs.nixlore.dev>
In-Reply-To: <136931@nixpkgs.nixlore.dev>
References: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931#issuecomment-915845782
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be done with `nix-store --restore`. For example:

    curl https://cache.nixos.org/nar/0h1sz9dlrxw377a01daqq83v0w5kq6f6gzhjp1ldj1v4iw49zkib.nar.xz \
      | unxz \
      | nix-store --restore ./hello-restore

So all you need to do is add a setup hook to the `nix` package to register the unpacking logic. See the `unzip` package for an example.
When this is done, you can add a test to Nix's `passthru.tests` by writing a derivation that has `nativeBuildInputs = [ nix ];` which should be sufficient to unpack a nar specified in `src`.
