From: "an-empty-string" <an-empty-string@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVE-20221017-0001: PolyMC appears to be compromised
Date: Mon, 17 Oct 2022 21:26:38 +0000
Message-ID: <196460.c1281516410@nixpkgs.nixlore.dev>
In-Reply-To: <196460@nixpkgs.nixlore.dev>
References: <196460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196460#issuecomment-1281516410
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a patch we can apply to disable the online updating features to make it safe?

The meta server seems to be configurable, and information is circulating about how to use the MultiMC metaserver instead: https://gist.github.com/Earthcomputer/dc65391f84a2c19ebac6c33506fd7751 -- but this by itself is probably not a workable solution for nixpkgs, given the history here.

Not using a meta server at all doesn't appear to be an option (edit: it is, see @Infinidoge's notes below -- but I think this disables creation/editing of instances? if this is the case, maybe not good for a patch to the package), but the current full contents of the PolyMC meta server are available at https://github.com/PolyMC/meta-polymc -- anyone forking could use this + the update scripts at https://github.com/PolyMC/meta to populate a trusted meta server, it looks like.
