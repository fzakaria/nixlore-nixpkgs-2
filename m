From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Sun, 20 Jun 2021 23:26:36 +0000
Message-ID: <127456.c864627069@nixpkgs.nixlore.dev>
In-Reply-To: <127456@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#issuecomment-864627069
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a spin and it works mostly well, both java 8 and 16 are detected by MultiMC. However, I have identified a possible annoyance. MultiMC does not support autoselecting the correct java version for a Minecraft version. Furthermore, MultiMC appears to prefer java 8 over java 16 by default (possibly because it is the first in the list alphabetically?).

![image](https://user-images.githubusercontent.com/1858154/122691400-77192600-d1fd-11eb-8ed9-b2909b7480e2.png)


Now there are two ways to approach this. Java 8 could simply be the default and everything would mostly work out of the box except for Minecraft 1.17 (and its snapshots)+, however this could be confusing to people less "in the know" about java versions and minecraft versions. I think it might be more reasonable to set java 16 by default (this will likely require an extra patch on top of MultiMC because this doesn't seem configurable at all) which would allow Minecraft 1.17 to run as well as most older versions except whatever modded stuff breaks on Java >8. For those cases, more technical modding users could simply change the java version of their modded instances to Java 8.

What do you think @musfay?
