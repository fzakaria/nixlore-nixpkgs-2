From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 09 Feb 2023 10:14:57 +0000
Message-ID: <215330.rc1101242270@nixpkgs.nixlore.dev>
In-Reply-To: <215330.rc1100882923@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.rc1100882923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1101242270
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -34,12 +36,17 @@ rustPlatform.buildRustPackage rec {
>        openssl
>      ];
>  
> -  # flag added because without end-to-end testing is ran which requires
> -  # additional tooling and servers to test
> +  # TODO: is there a way to spawn an IMAP server to run integration
> +  # tests?

In general, the phase running test is check phase
https://gsc.io/70266391-48a6-49be-ab5d-acb5d7f17e76-nixpkgs/doc/nixpkgs-manual/html/sec-stdenv-phases.html#ssec-check-phase

For Rust application, we use `rustPlatform.buildRustPackage`, so we will not directly touch the check phase.  Here is the instruction of test part of `buildRustpackage`
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#running-package-tests-running-package-tests

I think nix package will be tested in a sandbox, using the docker pull image from the network will not work.(unless the all docker image is included in the commit, but it sounds crazy) If you decide to use a stand-alone `.jar` file for testing.  It should be included in the commit.  Such that everything will be really reproducible. 

I have checked the lib in sourcehut, and find out the package for your testing environment. :smile: However, I still think if the test case can handle in-side Rust, and leaving nix package with the standard `buildRustpackage` will be a good thing for maintenance in the future.  Also, Himalaya contributors not using Nix can also use the test environment for this solution.  If something is not clear or I can help.  Please let me know.
