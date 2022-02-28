From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Mon, 28 Feb 2022 19:44:44 +0000
Message-ID: <161003.c1054600907@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1054600907
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode

> For any app that isn’t already installed, I don’t think that will work. There’s a circular dependency. To get something out of the database, you have to install the app, but to install the app, you have to build it first, but to build it, you need information from the installed app.

I don't really see the problem here. Any MIME types that map to Apple's pre-defined UTI will resolve just fine. Any MIME types that don't would always only end up in the database with a custom UTI. `org.nixos.audio.opus` seems to me as good as any custom UTI and multiple Nix-managed apps would use this same custom UTI. This custom UTI wouldn't be compatible with other apps that define other custom UTI but I don't think we can possibly achieve that unless there's an interoperability standard about formulating UTI for MIME types that I'm unaware of.

The only UTI I could see having to install an app for first are custom UTI defined by an app but since we're creating the app bundle here there is no app bundle that might contain custom UTI other than the ones we generate according to the above scheme. So there can't be a need to install them first to get the custom UTI.

Am I misunderstanding something?
