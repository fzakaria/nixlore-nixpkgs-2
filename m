From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 09 Feb 2023 09:13:29 +0000
Message-ID: <215330.rc1101169686@nixpkgs.nixlore.dev>
In-Reply-To: <215330.rc1100882923@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.rc1100882923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1101169686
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

Hi @soywod  
Here is some information that could be helpful.

Nix package `openjdk17-bootstrap` and `greenmail` work well with this command 

`java -Dgreenmail.setup.test.all -Dgreenmail.hostname=0.0.0.0 -Dgreenmail.auth.disabled -Dgreenmail.verbose -jar /tmp/greenmail-standalone-1.6.13.jar`

The jar file is downloaded from here.
https://greenmail-mail-test.github.io/greenmail/#download
