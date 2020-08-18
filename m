From: "troydm" <troydm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8192eu: 4.4.1.20190319 -> 4.4.1.20200620
Date: Tue, 18 Aug 2020 12:10:43 +0000
Message-ID: <95497.c675440236@nixpkgs.nixlore.dev>
In-Reply-To: <95497@nixpkgs.nixlore.dev>
References: <95497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95497#issuecomment-675440236
X-GitHub-Login: troydm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt it's needed during build process to determine something. Honestly I don't remember which thing it determines but if it's not there you'll see error message in build log, process won't stop tho and module will be built anyway, but it's good to have less errors

Following is snippet to add it:

{ stdenv, lib, fetchFromGitHub, kernel, bc }:

buildInputs = [ bc ];
