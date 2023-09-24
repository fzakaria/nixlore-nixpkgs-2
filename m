From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Sun, 24 Sep 2023 20:04:33 +0000
Message-ID: <254798.c1732657757@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1732657757
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly pinging the maintainers for the remaining high-risk use cases:

- @ludovicopiero @wrmilling armcord still uses vulnerable Electron 26.1.0. Please get upstream to fix their security vulnerabilities.
- @ShamrockLee caprine-bin is presumably built by upstream from Electron 24.1.3 from 151 days ago. Please get upstream to fix their security vulnerabilities. (Additionnally, why is this a binary build instead of something we build from source?)
- ~~@MP2E @Scrumplex @Artturin @Infinidoge @jopejoe1 Discord doesn't seem to have an update for this. Unless you have some evidence otherwise, I'm fairly sure it's still vulnerable to this CVE. Please get upstream to fix their security vulnerabilities.~~
- ~~@mkg20001 @gilice Fluffychat is impacted via some Flutter dep, which is fixed in master (https://groups.google.com/g/flutter-announce/c/b81TwwJkp5w) but not in 23.05. Please figure out how we can avoid having a vulnerable libwebp vendored in your Flutter app on 23.05.~~
- @toschmidt mailspring uses Electron 17, which is hopelessly out of date, EOL, and insecure. Please get upstream to fix their security vulnerabilities.
- @jokogr mattermost-desktop is out of date in nixpkgs. Their latest release is based on Electron 26.1.0, which is also insecure. Please get upstream to fix their security vulnerabilities.
- @gbtb rocketchat-desktop also needs a bump in release-23.05. I've started the backport process via the master PR, please test it and let me know when it's ready to be merged.
- ~~@equirosa @Mic92 @urandom2 signal-desktop-beta is still vulnerable on 23.05. As mentioned in the master PR a few days ago, this needs a cherry-pick.~~
- ~~@amaxine @mmahut slack released 4.34.119 12 days ago, presumably containing a fix for this. Please bump master and cherry-pick to 23.05, cc me on the PRs.~~

Everything in this list that hasn't been updated by Friday 2023-09-29 00:00 UTC will be marked as insecure next weekend.
