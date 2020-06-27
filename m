From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/undervolt: misc cleanups / fixes
Date: Sat, 27 Jun 2020 15:23:01 +0000
Message-ID: <90144.c650574524@nixpkgs.nixlore.dev>
In-Reply-To: <90144@nixpkgs.nixlore.dev>
References: <90144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90144#issuecomment-650574524
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank for the feedback @Atemu and thanks for the PR updating the description.

With regards to your other points:

> The option type change breaks configs as you can no longer use strings. This should at least be documented in the release notes.

I thought the errors are fairly clear IMO and considering the small scope I thought that perhaps adding a release note wasn't really warranted in this instance.
Also since you raised some other issues maybe we should wait until we settle down on what the interface is going to look like?

> The newly introduced power limit option in 0.3.0 has an attribute which allows floats. The Nixopt for it would have to be a string which would be inconsistent with the rest.

Why would it have to be a string?

> IMO we should keep the options as strings. They're command line flags passed as strings anyways, not numbers we do calculations with.

Right, however my intention with the change was to better convey what values the module expects. Sure, we are not doing computation however passing strings in places where we really ask for an integer or other numeric type feels fairly awkward. Do you see any other potential downsides to keeping them as integers or do you feel strongly about reverting them back to strings?
