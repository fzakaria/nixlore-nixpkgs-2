From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Tue, 24 Jan 2023 16:40:25 +0000
Message-ID: <212296.r1267860968@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#pullrequestreview-1267860968
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Validating this PR even if we couldn't find an agreement on the PHAR building workflow.

There were a few things bugging me out with this PR:

0. There's no way to download the PHAR from Github just like any other PHP tools distributed in a PHAR, the only place to download it is from the website at: https://files.magerun.net/ and in a Github repository at https://github.com/netz98/n98-magerun2-dist/
1. No way for me to check how the PHAR was built, and "_built on my machine_" is not an option. I proposed a way to build the PHAR on Github, but it has been rejected because there is already a custom workflow in place. That workflow is opaque for us. [To quote the author](https://github.com/netz98/n98-magerun/pull/1277#issuecomment-1401846581), I don't trust Microsoft either, but I trust openness and simple clear and open processes only. When it comes to distributing binaries, opaque processes is actually what Microsoft is doing. And yes, between a PHAR built on Github and a PHAR "built on my machine", I trust Github here, and therefore Microsoft.
2. For sure the PHAR is signed, but that does not  prevent it to be tampered by anybody having access to the author's private key. And no, nobody wants to spend time opening the PHAR to check every single file. This is not an option either. 
3. Just for my own information, I tried to verify the PHAR, but I was unable to find the public key of the author (maybe @cmuench you can help with that?) (command line to run: `gpg --keyid-format long --list-options show-keyring n98-magerun-latest.phar.asc`)

In the end, we finally choose to use the PHAR from Github so it can be automatically updated by r-ryantm as soon as there is an update.

See the related discussion at: https://github.com/netz98/n98-magerun2/issues/1098, https://github.com/netz98/n98-magerun2/pull/1101 and https://github.com/netz98/n98-magerun/pull/1277

Reviewed-by: drupol <drupol@users.noreply.github.com>
