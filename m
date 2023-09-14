From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: fix javascript evaluation
Date: Thu, 14 Sep 2023 17:20:23 +0000
Message-ID: <246830.c1719852811@nixpkgs.nixlore.dev>
In-Reply-To: <246830@nixpkgs.nixlore.dev>
References: <246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246830#issuecomment-1719852811
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for the ping.

There has to be a less dramatic way to fix this. Temurin is still the JRE used by upstream and I'd prefer not to deviate from what upstream does, when possible.

Looking at the error message, I'd bet a shiny nickel on this being some sort of classpath snafu. We're using the JAR compiled by upstream but maybe they don't actually test the JAR releases this extensively, and the JAR contains a lot of duplicate files from the looks of it.
