From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Tue, 22 Mar 2022 19:28:32 +0000
Message-ID: <155517.c1075545444@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1075545444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding changing `publicKey` to `publicKeys` but keeping the "using the attribute name as a host name", the problems with that are that:
- Some hosts don't have a reasonable default host name, e.g. machines only accessible by IP (as also mentioned in https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1069967355)
- It adds the relatively arbitrary restriction that all entries for the same host need to share all options for different public key. Just as an example, reading through `man sshd` to see the `known_hosts` file format, there's a `@revoked` prefix that can be used to revoke specific keys, something that could not be supported with `publicKeys` as a list.
