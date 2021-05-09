From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Update haskellPackages
Date: Sun, 09 May 2021 14:07:49 +0000
Message-ID: <122286.c835814699@nixpkgs.nixlore.dev>
In-Reply-To: <122286@nixpkgs.nixlore.dev>
References: <122286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122286#issuecomment-835814699
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. This is going great! We have gained about 700 more working packages. :tada:.

* On x86-linux we are left with 20 to 30 build errors.
* All those packages are not marked broken right now, because they do not fail itself but have a failing dependency.
* The transitive broken script does not detect them because for the failing dependency there is no hydra job.

Until this point I am certain.

I looked into some of them and I have the feeling the biggest reason for this are packages that have license `unknown`. They seem to get a `hydra-platform = none` from hackage2nix.

This is not a huge problem either way. In the worst case I just mark them manually broken.
But I am not sure what the most principled way forward is. It strikes me as a bit weird anyways that we don‘t have jobs with `unknown` license but then we take no issue in building them for reverse dependencies?

Any opinions?
