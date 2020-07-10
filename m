From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode insiders is not actually insiders version.
Date: Fri, 10 Jul 2020 19:58:28 +0000
Message-ID: <92565.c656863747@nixpkgs.nixlore.dev>
In-Reply-To: <92565@nixpkgs.nixlore.dev>
References: <92565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92565#issuecomment-656863747
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't suppose to be, afaik, the source url you provided links to the latest insiders build (I believe), which can change on as often as 2-4 times a day (depending on releases).

The `isInsiders` is suppose to provide compatibility for a source that is of an insiders build, thus why it's called "is insiders" and not "insiders" or "to insiders". Though it is a problem in part because I never really documented it since I didn't see anyone using the insiders build when I made the change.

Will close since it's not really something that will be fixed given its status. Reference to a sample usage through Nix, https://github.com/NixOS/nixpkgs/pull/49716#discussion_r312700345.

Or if you're using flakes, you can setup a Github Action that updates the sha256, as what I did https://github.com/eadwu/flakes/tree/rolling/pkgs/vscode-insiders, which updates every hour (though you may want to consider some security? implications).
