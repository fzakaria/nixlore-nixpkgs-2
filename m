From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Thu, 17 Mar 2022 02:45:37 +0000
Message-ID: <155517.c1069967355@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1069967355
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very happy with the deprecation of `hostNames`.

Previously the attribute names of `knownHosts` didn't have any meaning associated with them, their only purpose was _naming_ the entries, so you could refer to them from other modules and override specific values. But now with this PR, the attribute name suddenly gained the semantics of "machines with this attribute name are expected to have this public key", and it's not just for naming purposes anymore. 

This becomes a bit more of a problem when you consider that the same host can have different host keys, in which case you need _multiple_ `knownHosts` entries, and the only way to do this is by providing multiple entries. In this case, this PR essentially forces the user to pick some arbitrary hostname that doesn't match what the machine is actually available under.

In addition, there can be hosts which aren't available under any "nice" name, such as just IP addresses. This PR encourages users to use IP addresses as the attribute name.
