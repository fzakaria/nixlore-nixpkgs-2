From: "tljuniper" <tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: shellopts with execute + timeout
Date: Wed, 13 Apr 2022 14:12:44 +0000
Message-ID: <167838.c1098102099@nixpkgs.nixlore.dev>
In-Reply-To: <167838@nixpkgs.nixlore.dev>
References: <167838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838#issuecomment-1098102099
X-GitHub-Login: tljuniper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the ofborg builds failed or timed out. Except for gnome, the failures can be reproduced on x86_64 on commit d888104 on which this MR is based, so I don't think they are related to the changes in this MR.

##### xmonad

This seems to be a compile issue (can be found by searching for `getXMonadDataDir` in the logs).

##### gnome (aarch64-linux only)

Opening the Gnome Terminal Window failed during the test.

##### nfs3.simple 

Test "client2 obtains lock after resetting client1" fails with a timeout. The test runs into the same issue on d888104e4c7 when testing locally, so this is presumably another issue.

##### Timeouts

- installer.simpleUefiSystemdBoot (aarch64-linux only)
- Firefox (x86_64-linux only)
- openssh (aarch64-linux only)
- installer.separateBoot (x86_64-linux only)
- chromium  (x86_64-linux only)

@roberth I'm unsure how to proceed here (with the tests and how to move the MR ahead in general). Can you help out?
