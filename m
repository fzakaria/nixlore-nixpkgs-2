From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 28 Mar 2021 14:31:57 +0000
Message-ID: <117881.c808904982@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-808904982
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***@***.*** That is a very fair point and one I had not immediately considered, I guess it is all the more relevant on NixOS as we can not as easily just grab the binary release.

It might be not that bad with some amount of `patchelf`, but apparently the issues one would find have some similarities to the issues one needs to figure out to update a source build. Probably simpler/fewer, though.

>Happy to rework this part as long as we can agree on some sort of policy going forward that I can document in the expressions. How about we continue using numbered releases (but do offer the aliases) and keep around releases not supported upstream for say six months? 

I am in favour of making -stable/-lts the default/recommended/documented/release-notes-mentioned way of doing things, pointing to the best approximation we have (I guess if latest is packaged in a half-broken way, this will continue pointing to the previous version). I, personally, is not even against immediate removal a short period after both conditions «upstream dropped support» and «things work as well as they worked for the previous release» hold. But preferably not before…

>Is there a good way to signal an upcoming deprecation to the Nixpkg end-user? I feel it is not really responsible on our side not to let them know that security patches etc. will not be coming their way.

Good question. I have a feeling that when the latest version is not packaged or not fully usable, the general policy would be against printing any warnings (both in terms of a top-level attribute not evaluating without warnings, which is a mandatory check for Nixpkgs, and in general terms of user having no way to get rid of the warning). We might even have a scheme where picking a numbered version requires going into something more complicated (possibly also not Hydra-built? not sure), so there partial support could even be a part of the attribute path; depends on what is the timeframe we are talking about,
