From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Sun, 20 Mar 2022 18:00:05 +0000
Message-ID: <155517.c1073301966@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1073301966
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) I'm having a hard time understanding the first use-case (multiple `knownHosts`). Can you give a code example of what this would look like?

2) Before this PR, the name of the attribute was not just an arbitrary label. It had meaning, unless `hostNames` was set.

3) If we want NixOS modules to have attrsets with arbitrary names for overriding purposes, this should be standard across NixOS modules. As it stands, there are plenty of places where we have lists that just can't easily be overwritten. (I acknowledge this is a downside, but it seems to be the standard nonetheless) It is quite confusing (IMO) to have one (or maybe a few) places where a value is morally a list but in fact is written as an attrset.
