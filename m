From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 24 Oct 2023 20:10:15 +0000
Message-ID: <257525.c1777961745@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1777961745
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The whole test file seems strange to me. Why isn't it just another few `installer.nix` tests? A lot of the code is basically copied from there.

Yes our tests are very much inspired by `installer.nix`. We've chosen to do them in another file for several reasons:
1) The `installer.nix` file has already a complicated logic and we would rather have our own simplified version that we're better able to maintain over time.
2) I think semantically clevis tests are not "installer" tests, they can suddenly fail even though the installer is still perfectly working. Having the tests separated makes sense. 

I know that having code duplication between `installer.nix` and `clevis.nix` is not ideal but I think it will need to easier maintenance, easier implementation and more readability for external users.
