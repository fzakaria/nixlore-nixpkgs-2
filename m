From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 20:05:46 +0000
Message-ID: <121756.c832972013@nixpkgs.nixlore.dev>
In-Reply-To: <121756@nixpkgs.nixlore.dev>
References: <121756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756#issuecomment-832972013
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it a bit unfortunate, that we have to download this jar file every time
when we start Jenkins.

When I download the `.war` file from this release page
https://github.com/jenkinsci/jenkins/releases/tag/jenkins-2.277.4 and extract
it, I see a file called `WEB-INF/lib/cli-2.277.4.jar` with 3.3M in size. With a
bit of luck this is exactly the file that we are downloading. This means we can
put it in the nix store and remove that portion of the `postStart` script.

This change would probably be better suited into the `jenkins` derivation
itself, rather then the module. Or, because the user can change `cfg.package` we
could make a derivation on the fly which extracts this cli-jar from there. I am
still not sure where it should go.
