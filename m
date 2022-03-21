From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Mon, 21 Mar 2022 19:48:41 +0000
Message-ID: <155517.c1074346800@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1074346800
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's about `known_hosts`, yes. there's no technical limitations if each entry has a list of keys on it, just one of documentation. eg if you have lists of keys but `hostNames` is deprecated you'd have to write
```
host = { extraHostNames = [ "a" ]; publicKeys = [ k1 k2 ]; };
b = { extraHostNames = [ "host" ]; publicKeys = [ k1 k3 ]; };
```
or
```
a = { extraHostNames = [ "host" ]; publicKeys = [ k1 k2 ]; };
b = { extraHostNames = [ "host" ]; publicKeys = [ k1 k3 ]; };
```
or
```
host = { publicKeys = [ k1 k2 k3 ]; };
a = { publicKeys = [ k1 k2 ]; };
b = { publicKeys = [ k1 k3 ]; };
```
all of those *work* but they somewhat obscure the fact that `host` is the primary name and `a`/`b` are just there by architectural accident. using labels like `host/primary` and `host/secondary` (which aren't valid host names) seems to communicate that intent more clearly.
