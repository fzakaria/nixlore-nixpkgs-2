From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sat, 03 Sep 2022 10:38:19 +0000
Message-ID: <189318.c1236092992@nixpkgs.nixlore.dev>
In-Reply-To: <189318@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1236092992
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> add a temporary option to be removed together with docbook, eg `documentation.nixos.options.renderFromMD` that defaults to `false` and allows opting in to the fully docbook-less option docs world as soon as the option comes around.

sgtm

> the unstabe manual should be built with both values for this option for time being, deprecation notices in the build should count as errors, and differences between the two build should count as errors as well.

Yes, for Nixpkgs' own CI we can and should be strict. I can think of two ways we should probably both implement
 - add `renderFromMD = true` to the `nixosTests`; perhaps even as a channel blocker(?)
 - configure the github action that builds the manual to set the option, or duplicate the action

These changes won't affect users, but keep nixpkgs prepared for the final change.
