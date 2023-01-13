From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: 4.4.0 -> 4.5.1
Date: Fri, 13 Jan 2023 06:53:57 +0000
Message-ID: <209299.r1246995881@nixpkgs.nixlore.dev>
In-Reply-To: <209299@nixpkgs.nixlore.dev>
References: <209299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209299#pullrequestreview-1246995881
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, mostly.  There is a preexisting issue with JVM version checking that prevents Squirrel from launching: Squirrel 4.5.0+ support Java 19[1] but (most of) the launcher scripts still incorrectly test for Java 17 or older.  I'll report this upstream and put a patch together for Nixpkgs.  But in the mean time, this update is an overall improvement.  When I pass `jre = jdk17` then Squirrel 4.5.1 works.

For the record, Squirrel's current behaviour when launching is to display the following message then exit.

> Your Java Virtual Machine version must be one of 11 12 13 14 15 16 17 to run SQuirreL
> JVM Version used: 19.0.1
> JVM Location: /nix/store/lnqmv17pb...-openjdk-19.0.1+10/lib/openjdk

[1] http://www.squirrelsql.org/#latestnews

Reviewed-by: khumba <khumba@users.noreply.github.com>
