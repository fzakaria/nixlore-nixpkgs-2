From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Thu, 31 Aug 2023 03:31:14 +0000
Message-ID: <252023.c1700317798@nixpkgs.nixlore.dev>
In-Reply-To: <252023@nixpkgs.nixlore.dev>
References: <252023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252023#issuecomment-1700317798
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that nixpkgs now forces the fortify setting, ignoring whats set in project's files.

So old method of disabling fortify for just one invocation is not enough

I've been trying to use `hardeningDisable = [ "fortify" ];` and then setting fortify settings in the environment, but that is not working. With `hardeningDisable = [ "fortify" ]`, the package builds, but with that set, it seems that trying to enable fortification in the environment has no effect. So not sure how to enable fortify for the built object files.
