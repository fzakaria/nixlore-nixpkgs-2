From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Sat, 28 May 2022 16:46:45 +0000
Message-ID: <174578.c1140295498@nixpkgs.nixlore.dev>
In-Reply-To: <174578@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#issuecomment-1140295498
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is a source build version and a downloaded and patched version, then both names should exist. If there is only one version the name should be libreoffice and the information that it is not source build should eventually be in meta when people figured out how they want to do that.

Done I renamed the darwin version to `libreoffice-bin`.

> I don't agree with that. There are good reasons why update scripts are not written in nix and have no tests. They are a bit flimsy and especially the ones that parse websites are fragile and cannot be made future proof. Ideally we would want to use some kind of API instead.

I completely agree that we should always use an api if available.
However, I am not convinced by your argument: *We have always written an update-script in bash, therefore this is the only right way to do that* and *if there is no api, you should not write an update script because parsing html is fragile and not future proof*. What I am doing here is merely the following:

1. I precompute the latest version and the sha256 by parsing some html (because I have not found an api) using nix.
2. I use this precomputed values in the update bash script using the recommended `update-source-version` script to update the version.
3. Since I update two platforms (aarch64-darwin and x86_64-darwin) I need to use a workaround by resetting the version first, which is also used in the [sublime4](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/editors/sublime/4/common.nix#L133-L139) derivation.

So I really don't understand why step number 1 is causing so much problems. Besides, the update-script is mostly used by maintainers (me) and if there are automated tests to help me spot changes to my source early, I really like that.

> You described a bug in the update script to me and I wanted to imply that it should be fixed because most other update scripts also can do that in one run.

No I did not describe a bug. You just commented that *We shouldn't need to reset the version first. This can be done in one go.* and I then pointed out that I couldn't make it work without the abovementioned workaround.

> PS: Just the fact that something works does not make it a good solution to a problem. It can work and at the same time be an ugly solution which shouldn't really be done.
I completely agree. But in my opinion it is always better to: first make it work and then beautiful. As I already said, if the update-script breaks in the future (because it is ugly, which you imply here), then I fix it and make it better.

I would love to get some other honest opinions on that topic. I am actively defending my rights as a maintainer to decide about the implementation details of the update script. Am I being too stubborn? @NixOS/nixpkgs-committers.
