From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Thu, 26 Oct 2023 18:43:36 +0000
Message-ID: <257525.c1781682572@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1781682572
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes our tests are very much inspired by installer.nix. We've chosen to do them in another file for several reasons:
>
> 1. The installer.nix file has already a complicated logic and we would rather have our own simplified version that we're better able to maintain over time.
> 2. I think semantically clevis tests are not "installer" tests, they can suddenly fail even though the installer is still perfectly working. Having the tests separated makes sense.
>
> I know that having code duplication between installer.nix and clevis.nix is not ideal but I think it will need to easier maintenance, easier implementation and more readability for external users.

It's not really simplified though. It still has most of the logic from `installer.nix`. And I'm not convinced that this actually eases maintenance. *Maybe* it eases *clevis* maintenance, but it complicates *NixOS* maintenance. Now there are two places instead of one to worry about. If I make a change to `installer.nix`, I now have to be aware of this other clevis test and I have check to see if I need to make the same change again. Clevis is not fundamentally different from LUKS in this regard, and we *do* have LUKS tests in `installer.nix`.

That said, I agree that the installer test is *sort of bloated*, in the sense that much of the logic for testing `nixos-*` CLI tools isn't necessary for many of the installer tests that are just trying to test that a certain storage medium works as the root file system. I would one day like to see these aspects of the installer tests factored into two different things (storage installer tests vs CLI tools installer tests), but that would be well out of scope for this PR of course.

I would much prefer to see the clevis tests sharing code in `installer.nix` instead of being its own duplicated thing. Factoring the installer test into simpler parts can be left as future work.
