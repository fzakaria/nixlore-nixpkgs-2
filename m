From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove openjdk 12, 13, 14, 15, 16
Date: Sat, 11 Jun 2022 23:42:30 +0000
Message-ID: <170825.c1153020450@nixpkgs.nixlore.dev>
In-Reply-To: <170825@nixpkgs.nixlore.dev>
References: <170825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170825#issuecomment-1153020450
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess for now we cannot remove them easily as they're needed to build the next jdks.

e.g. for 17 you need 16 to compile. So 16 is the so called bootstrap jdk.

I had a look at the current implementation. Currently for non x86 jdk builds NixOS is using adoptopenjdk binary builds and for x86 NixOS is using previous nixos packaged variant.

Basically the problem is that nor OpenJDK nor Adoptium is currently providing x86 builds for linux which we could use as binary bootstrap jdk.
